#!/usr/bin/env python3
"""
Download all trek images from the Excel export (with resolved direct URLs)
into per-trek folders, upload them to Supabase Storage bucket `trek_images`,
and generate `sql db files/update_trek_images_supabase.sql`.

Usage:
  # Step 1: Download & validate images only (no key needed)
  python3 scripts/download_and_upload_trek_images.py --download-only

  # Step 2: Upload downloaded images to Supabase Storage & generate SQL
  export SUPABASE_SERVICE_ROLE_KEY="your-service-role-key"
  python3 scripts/download_and_upload_trek_images.py
"""
import argparse
import concurrent.futures
import json
import mimetypes
import os
import re
import sys
import urllib.error
import urllib.parse
import urllib.request
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_XLSX = ROOT / 'trek packages.xlsx'
DEFAULT_CACHE_DIR = ROOT / 'trek_images_download'
DEFAULT_SQL_OUT = ROOT / 'sql db files' / 'update_trek_images_supabase.sql'
BUCKET = 'trek_images'

EXT_MAP = {
    'image/jpeg': '.jpg',
    'image/jpg': '.jpg',
    'image/png': '.png',
    'image/webp': '.webp',
    'image/gif': '.gif',
    'image/avif': '.avif',
}


def load_env_value(key: str) -> str:
    val = os.environ.get(key, '').strip()
    if val:
        return val
    env_file = ROOT / '.env'
    if env_file.exists():
        for line in env_file.read_text(encoding='utf-8').splitlines():
            line = line.strip()
            if line.startswith(f'{key}='):
                return line.split('=', 1)[1].strip().strip('"').strip("'")
    return ''


def slugify(text: str) -> str:
    s = text.lower().strip()
    s = re.sub(r'[^a-z0-9]+', '-', s)
    return s.strip('-') or 'trek'


def sql_str(s: str) -> str:
    return "'" + str(s).replace("'", "''") + "'"


def read_treks(xlsx_path: Path, resolved_map: dict):
    with zipfile.ZipFile(xlsx_path) as z:
        ns = {'m': 'http://schemas.openxmlformats.org/spreadsheetml/2006/main'}
        ss = []
        if 'xl/sharedStrings.xml' in z.namelist():
            root = ET.fromstring(z.read('xl/sharedStrings.xml'))
            for si in root.findall('m:si', ns):
                ss.append(''.join(t.text or '' for t in si.iter('{http://schemas.openxmlformats.org/spreadsheetml/2006/main}t')))
        sheet_xml = ET.fromstring(z.read('xl/worksheets/sheet1.xml'))
        rows = sheet_xml.findall('.//m:sheetData/m:row', ns)
        hmap = {}
        if 'xl/worksheets/_rels/sheet1.xml.rels' in z.namelist():
            hrels = ET.fromstring(z.read('xl/worksheets/_rels/sheet1.xml.rels'))
            hmap = {r.attrib['Id']: r.attrib['Target'] for r in hrels}
        hyperlinks = {
            hl.attrib.get('ref'): hmap.get(hl.attrib.get('{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id'))
            for hl in sheet_xml.findall('.//m:hyperlinks/m:hyperlink', ns)
        }

        def cell_val(c):
            t = c.attrib.get('t')
            v = c.find('m:v', ns)
            if v is None:
                is_el = c.find('m:is', ns)
                if is_el is not None:
                    return ''.join(x.text or '' for x in is_el.iter('{http://schemas.openxmlformats.org/spreadsheetml/2006/main}t'))
                return ''
            return ss[int(v.text)] if t == 's' else (v.text or '')

        def clean_url(raw, hl):
            u = (hl or '').strip() if (hl and hl.startswith('https://share.google/')) else (raw or '').strip()
            if not u:
                return ''
            if u.startswith('/share.google/'):
                u = 'https:/' + u
            if 'https:/https://' in u:
                u = u[u.rfind('https://'):].strip()
            if 'google.com/imgres' in u:
                return ''
            if u.startswith('https://share.google/'):
                return resolved_map.get(u, '')
            return u

        treks = []
        for r in rows[1:]:
            rn = int(r.attrib['r'])
            if rn > 113:
                continue
            vals = {}
            for c in r.findall('m:c', ns):
                ref = c.attrib['r']
                col = ''.join(ch for ch in ref if ch.isalpha())
                vals[col] = cell_val(c)
            tid = vals.get('A', '').strip()
            title = vals.get('B', '').strip()
            if not tid or not title:
                continue
            cover = clean_url(vals.get('AK', ''), hyperlinks.get(f'AK{rn}'))
            gallery = []
            seen = set()
            for col in ['AL', 'AM', 'AN', 'AO', 'AP', 'AQ', 'AR']:
                u = clean_url(vals.get(col, ''), hyperlinks.get(f'{col}{rn}'))
                if u and u not in seen:
                    seen.add(u)
                    gallery.append(u)
            if not cover and gallery:
                cover = gallery[0]
            treks.append({
                'id': tid,
                'title': title,
                'slug': slugify(title),
                'cover': cover,
                'gallery': gallery,
            })
        return treks


def guess_ext(content_type: str, url: str) -> str:
    ct = (content_type or '').split(';')[0].strip().lower()
    if ct in EXT_MAP:
        return EXT_MAP[ct]
    path = urllib.parse.urlparse(url).path.lower()
    for ext in ('.jpg', '.jpeg', '.png', '.webp', '.gif', '.avif'):
        if path.endswith(ext):
            return '.jpg' if ext == '.jpeg' else ext
    return '.jpg'


def download_one(url: str, dest_base: Path):
    if not url or not url.startswith(('http://', 'https://')):
        return None, '', 'invalid_url'
    for ext in ('.jpg', '.png', '.webp', '.gif', '.avif'):
        candidate = dest_base.with_suffix(ext)
        if candidate.exists() and candidate.stat().st_size > 1024:
            ct = mimetypes.guess_type(str(candidate))[0] or 'image/jpeg'
            return candidate, ct, 'cached'

    req = urllib.request.Request(
        url,
        headers={
            'User-Agent': 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
            'Accept': 'image/avif,image/webp,image/apng,image/*,*/*;q=0.8',
        },
    )
    try:
        with urllib.request.urlopen(req, timeout=15) as resp:
            ct = (resp.headers.get('Content-Type') or '').split(';')[0].strip().lower()
            if not ct.startswith('image/'):
                return None, ct, f'non_image:{ct}'
            data = resp.read()
        if len(data) < 1024:
            return None, ct, 'too_small'
        ext = guess_ext(ct, url)
        dest = dest_base.with_suffix(ext)
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(data)
        return dest, ct, 'ok'
    except Exception as e:
        return None, '', f'err:{type(e).__name__}'


def upload_one(supabase_url: str, service_key: str, storage_path: str, local_path: Path, content_type: str):
    endpoint = f'{supabase_url.rstrip("/")}/storage/v1/object/{BUCKET}/{urllib.parse.quote(storage_path)}'
    data = local_path.read_bytes()
    headers = {
        'apikey': service_key,
        'Content-Type': content_type or 'image/jpeg',
        'x-upsert': 'true',
    }
    if service_key.startswith('eyJ'):
        headers['Authorization'] = f'Bearer {service_key}'
    req = urllib.request.Request(
        endpoint,
        data=data,
        method='POST',
        headers=headers,
    )
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            if 200 <= resp.status < 300:
                return f'{supabase_url.rstrip("/")}/storage/v1/object/public/{BUCKET}/{storage_path}', 'ok'
            return None, f'http_{resp.status}'
    except urllib.error.HTTPError as e:
        detail = ''
        try:
            detail = e.read().decode('utf-8', errors='ignore')[:160]
        except Exception:
            pass
        return None, f'http_{e.code}:{detail}'
    except Exception as e:
        return None, f'err:{type(e).__name__}'


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--xlsx', type=Path, default=DEFAULT_XLSX)
    parser.add_argument('--resolved-map', type=Path, default=None)
    parser.add_argument('--cache-dir', type=Path, default=DEFAULT_CACHE_DIR)
    parser.add_argument('--sql-out', type=Path, default=DEFAULT_SQL_OUT)
    parser.add_argument('--download-only', action='store_true')
    parser.add_argument('--workers', type=int, default=12)
    args = parser.parse_args()

    resolved_map = {}
    if args.resolved_map and args.resolved_map.exists():
        resolved_map = json.loads(args.resolved_map.read_text(encoding='utf-8'))

    supabase_url = load_env_value('SUPABASE_URL')
    service_key = load_env_value('SUPABASE_SERVICE_ROLE_KEY')

    if not args.download_only and (not supabase_url or not service_key):
        print('ERROR: SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are required for upload.', file=sys.stderr)
        print('Run with --download-only first, or export SUPABASE_SERVICE_ROLE_KEY before uploading.', file=sys.stderr)
        sys.exit(1)

    treks = read_treks(args.xlsx, resolved_map)
    print(f'Loaded {len(treks)} treks from {args.xlsx}')

    tasks = []
    for t in treks:
        folder = args.cache_dir / t['slug']
        if t['cover']:
            tasks.append((t['id'], t['slug'], 'cover', t['cover'], folder / 'cover'))
        for idx, url in enumerate(t['gallery'], 1):
            tasks.append((t['id'], t['slug'], f'img_{idx}', url, folder / str(idx)))

    print(f'Downloading {len(tasks)} images into {args.cache_dir} ...')
    downloaded = {}
    dl_ok = dl_cached = dl_fail = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = {ex.submit(download_one, url, dest): (tid, slug, slot, url) for tid, slug, slot, url, dest in tasks}
        for i, fut in enumerate(concurrent.futures.as_completed(futs), 1):
            tid, slug, slot, url = futs[fut]
            path, ct, status = fut.result()
            if path:
                downloaded[(tid, slot)] = (path, ct, url, f'{slug}/{path.name}')
                if status == 'cached':
                    dl_cached += 1
                else:
                    dl_ok += 1
            else:
                dl_fail += 1
            if i % 100 == 0 or i == len(tasks):
                print(f'  Download progress: {i}/{len(tasks)} (ok={dl_ok}, cached={dl_cached}, fail={dl_fail})')

    if args.download_only:
        print(f'Download-only finished: ok={dl_ok}, cached={dl_cached}, failed={dl_fail}')
        return

    print(f'Uploading {len(downloaded)} images to Supabase Storage bucket `{BUCKET}` ...')
    uploaded = {}
    up_ok = up_fail = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        futs = {
            ex.submit(upload_one, supabase_url, service_key, spath, lpath, ct): (tid, slot, orig_url)
            for (tid, slot), (lpath, ct, orig_url, spath) in downloaded.items()
        }
        for i, fut in enumerate(concurrent.futures.as_completed(futs), 1):
            tid, slot, orig_url = futs[fut]
            pub_url, status = fut.result()
            if pub_url:
                uploaded[(tid, slot)] = pub_url
                up_ok += 1
            else:
                up_fail += 1
            if i % 100 == 0 or i == len(downloaded):
                print(f'  Upload progress: {i}/{len(downloaded)} (ok={up_ok}, fail={up_fail})')

    # Generate SQL update pointing to Supabase Storage URLs, falling back to direct source link
    lines = [
        '-- ==============================================================================',
        f'-- UPDATE TREK IMAGES TO SUPABASE STORAGE BUCKET ({BUCKET})',
        '-- Uses Supabase public URL when uploaded, otherwise falls back to direct URL.',
        '-- ==============================================================================',
        '',
        'BEGIN;',
        '',
    ]
    for t in treks:
        tid = t['id']
        final_cover = uploaded.get((tid, 'cover'), t['cover'])
        final_gallery = [uploaded.get((tid, f'img_{idx}'), url) for idx, url in enumerate(t['gallery'], 1)]
        if not final_cover and not final_gallery:
            continue
        lines.append(f"-- [{t['title']}]")
        lines.append('UPDATE public.trips SET')
        if final_cover:
            lines.append(f'    image_url = {sql_str(final_cover)},')
        lines.append(f'    images = {sql_str(json.dumps(final_gallery, ensure_ascii=False))}::jsonb')
        lines.append(f"WHERE id = {sql_str(tid)}::uuid;")
        lines.append('')
    lines.append('COMMIT;')
    args.sql_out.write_text('\n'.join(lines), encoding='utf-8')
    print(f'Wrote {args.sql_out} (uploaded={up_ok}, upload_failed={up_fail}, download_failed={dl_fail})')


if __name__ == '__main__':
    main()

