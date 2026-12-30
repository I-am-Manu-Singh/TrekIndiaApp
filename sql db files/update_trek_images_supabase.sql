-- ==============================================================================
-- UPDATE TREK IMAGES TO SUPABASE STORAGE BUCKET (trek_images)
-- Uses Supabase public URL when uploaded, otherwise falls back to direct URL.
-- ==============================================================================

BEGIN;

-- [Kedarkantha Trek]
UPDATE public.trips SET
    image_url = 'https://www.thesearchingsouls.com/wp-content/uploads/2025/09/DJI_0500-1.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarkantha-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarkantha-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarkantha-trek/3.jpg", "https://www.adventurenation.com/blog/wp-content/uploads/2018/05/KedarkanthaTrek-900x530.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarkantha-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarkantha-trek/6.webp"]'::jsonb
WHERE id = '8e38aa48-a698-4090-8180-f3734a8952e3'::uuid;

-- [Har Ki Dun Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/har-ki-dun-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/har-ki-dun-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/har-ki-dun-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/har-ki-dun-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/har-ki-dun-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/har-ki-dun-trek/5.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=657902199980918"]'::jsonb
WHERE id = '78301824-9b8a-465e-a622-472686238c72'::uuid;

-- [Dayara Bugyal Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dayara-bugyal-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dayara-bugyal-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dayara-bugyal-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dayara-bugyal-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dayara-bugyal-trek/4.jpg", "https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/aea8dbce-8f0a-4618-a964-a1ad7e5c0d32.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dayara-bugyal-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dayara-bugyal-trek/7.webp"]'::jsonb
WHERE id = 'c0b95fd6-5750-4e50-bddb-ff18f848742e'::uuid;

-- [Gulabi Kantha Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gulabi-kantha-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gulabi-kantha-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gulabi-kantha-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gulabi-kantha-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gulabi-kantha-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gulabi-kantha-trek/5.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gulabi-kantha-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gulabi-kantha-trek/7.png"]'::jsonb
WHERE id = '82f3168c-6bc2-47d2-ba83-f86678249609'::uuid;

-- [Brahmtal Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/brahmtal-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/brahmtal-trek/1.webp", "https://www.thesearchingsouls.com/wp-content/uploads/2025/09/brahmatal-2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/brahmtal-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/brahmtal-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/brahmtal-trek/5.webp", "https://himalayansunshine.com/wp-content/uploads/2022/11/DSC_8942.jpg"]'::jsonb
WHERE id = 'b381be3b-a3ea-4713-8b77-369d1aa860fc'::uuid;

-- [Roopkund Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/roopkund-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/roopkund-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/roopkund-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/roopkund-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/roopkund-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/roopkund-trek/5.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/roopkund-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/roopkund-trek/7.jpg"]'::jsonb
WHERE id = '4f0cdb06-d998-4fa6-8900-fb96700f9af6'::uuid;

-- [Kuari Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kuari-pass-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kuari-pass-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kuari-pass-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kuari-pass-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kuari-pass-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kuari-pass-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kuari-pass-trek/6.jpg"]'::jsonb
WHERE id = '18f7839a-8afe-41e3-af32-45980f842aeb'::uuid;

-- [Pangarchulla & Kuari Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pangarchulla-kuari-pass-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pangarchulla-kuari-pass-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pangarchulla-kuari-pass-trek/2.webp", "https://lookaside.fbsbx.com/lookaside/crawler/instagram/DPan80ak7sa/0/image.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pangarchulla-kuari-pass-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pangarchulla-kuari-pass-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pangarchulla-kuari-pass-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pangarchulla-kuari-pass-trek/7.webp"]'::jsonb
WHERE id = 'fbc483e9-59e2-4a8c-8412-d9c6b5c23721'::uuid;

-- [Chopta - Chandrashilla -Tungnath Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chopta-chandrashilla-tungnath-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chopta-chandrashilla-tungnath-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chopta-chandrashilla-tungnath-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chopta-chandrashilla-tungnath-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chopta-chandrashilla-tungnath-trek/4.avif", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1123321267810570", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chopta-chandrashilla-tungnath-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chopta-chandrashilla-tungnath-trek/7.webp"]'::jsonb
WHERE id = 'de17ac8a-2f02-4ace-a99f-172425bc9ee3'::uuid;

-- [Valley of Flowers Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/valley-of-flowers-trek/cover.png',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/valley-of-flowers-trek/1.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/valley-of-flowers-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/valley-of-flowers-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/valley-of-flowers-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/valley-of-flowers-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/valley-of-flowers-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/valley-of-flowers-trek/7.jpg"]'::jsonb
WHERE id = '1353a3e1-77fd-4dbf-920f-9325c66f53e3'::uuid;

-- [Bali Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bali-pass-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bali-pass-trek/1.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bali-pass-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bali-pass-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bali-pass-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bali-pass-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bali-pass-trek/6.webp"]'::jsonb
WHERE id = 'd938a953-490a-49f8-808a-4680734bbc95'::uuid;

-- [Satopanth Lake Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/satopanth-lake-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/satopanth-lake-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/satopanth-lake-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/satopanth-lake-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/satopanth-lake-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/satopanth-lake-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/satopanth-lake-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/satopanth-lake-trek/7.webp"]'::jsonb
WHERE id = '11e3149c-4385-4879-806e-805e3860a75c'::uuid;

-- [Kagbhusandi Lake Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kagbhusandi-lake-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kagbhusandi-lake-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kagbhusandi-lake-trek/2.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=970515411759219", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kagbhusandi-lake-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kagbhusandi-lake-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kagbhusandi-lake-trek/6.jpg"]'::jsonb
WHERE id = '2ea4b5ba-af65-4e3b-8bb2-c966592c316c'::uuid;

-- [Bagini Glacier Trek]
UPDATE public.trips SET
    image_url = 'https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/086e97c8-701d-4836-b771-82b2b23e8141.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagini-glacier-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagini-glacier-trek/2.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagini-glacier-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagini-glacier-trek/4.avif", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=2707258382672428", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagini-glacier-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagini-glacier-trek/7.avif"]'::jsonb
WHERE id = 'd0bdc80f-d487-4d8c-98f0-b5cef9424822'::uuid;

-- [Nanda Devi E.B.C Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nanda-devi-e-b-c-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nanda-devi-e-b-c-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nanda-devi-e-b-c-trek/2.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nanda-devi-e-b-c-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nanda-devi-e-b-c-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nanda-devi-e-b-c-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nanda-devi-e-b-c-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nanda-devi-e-b-c-trek/7.webp"]'::jsonb
WHERE id = '0a0811e4-3387-44db-9542-d289eb3365f2'::uuid;

-- [Om Parvat Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/om-parvat-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/om-parvat-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/om-parvat-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/om-parvat-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/om-parvat-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/om-parvat-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/om-parvat-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/om-parvat-trek/7.jpg"]'::jsonb
WHERE id = '7ae8f83f-e5ab-4d6c-a096-10ebaad9c31f'::uuid;

-- [Nag Tibba Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nag-tibba-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nag-tibba-trek/1.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nag-tibba-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nag-tibba-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nag-tibba-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nag-tibba-trek/5.webp"]'::jsonb
WHERE id = '09bd2b3d-ddf5-4e3c-b3e3-11aed4c78380'::uuid;

-- [Phullara Ridge Trek]
UPDATE public.trips SET
    image_url = 'https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=780699075682616',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phullara-ridge-trek/1.jpg", "https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/789d75b6-1448-4144-a566-77f5113107b7.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phullara-ridge-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phullara-ridge-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phullara-ridge-trek/5.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phullara-ridge-trek/6.webp"]'::jsonb
WHERE id = 'ea2044d5-509e-4d51-8de4-e1e73c0b5355'::uuid;

-- [Niti Valley Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/niti-valley-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/niti-valley-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/niti-valley-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/niti-valley-trek/3.webp", "http://www.auliskiing.in/images/Auli-Uttarakhand-gorson trek nandadevi peak.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/niti-valley-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/niti-valley-trek/6.webp"]'::jsonb
WHERE id = '5d49d2a6-2909-4669-8b30-05fb476c4cb1'::uuid;

-- [Deorital Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deorital-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deorital-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deorital-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deorital-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deorital-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deorital-trek/5.jpg", "https://thecrazymountaineers.com/images/packages/15/gallery/deoria-tal-chopta-chandrashila-trek2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deorital-trek/7.avif"]'::jsonb
WHERE id = 'e28ee272-e1d7-43cc-ae10-29113d9ca61a'::uuid;

-- [Spiti Valley Tour]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/spiti-valley-tour/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/spiti-valley-tour/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/spiti-valley-tour/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/spiti-valley-tour/3.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1157848549891664", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/spiti-valley-tour/5.jpg", "https://i0.wp.com/stampedmoments.com/wp-content/uploads/2025/08/tabo-monastery-spiti-2.jpg?fit=1024,683&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/spiti-valley-tour/7.jpg"]'::jsonb
WHERE id = '5e57fd7d-0954-4ad3-9205-176036cb68e2'::uuid;

-- [Vasuki Tal Trek]
UPDATE public.trips SET
    image_url = 'https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=2462602384192643',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/vasuki-tal-trek/1.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=275507270839301", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/vasuki-tal-trek/3.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=979212805567686", "https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/df91c81f-7b5a-44ec-9785-f03fca62c29b.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/vasuki-tal-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/vasuki-tal-trek/7.jpg"]'::jsonb
WHERE id = '3649c11e-e6ce-49cd-9772-6a46e6fcd097'::uuid;

-- [Kyarkoti Trek]
UPDATE public.trips SET
    image_url = 'https://i0.wp.com/experiencethehimalayas.in/wp-content/uploads/2021/03/IMG_20200807_165948-rotated.jpg?fit=768,1024&ssl=1',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kyarkoti-trek/1.jpg", "https://i0.wp.com/experiencethehimalayas.in/wp-content/uploads/2021/03/76680.jpeg?fit=768,1024&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kyarkoti-trek/3.webp", "https://share.google/error", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kyarkoti-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kyarkoti-trek/6.avif"]'::jsonb
WHERE id = '6e732541-7901-47ad-979a-ca65d7bfbf25'::uuid;

-- [Ranthan Kharak Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ranthan-kharak-trek/cover.jpg',
    images = '["https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/91763b0c-b8ca-4974-b9b5-b0b9fa4785ef.webp", "https://www.wanderinman.com/assets/expeditions/127/Ranthan Kharak Trek Wanderin Man Adventures.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ranthan-kharak-trek/3.webp", "https://www.wanderinman.com/assets/expeditions/127/Wanderin Man Adventure Trekking in India.png", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=2086874548287001", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ranthan-kharak-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ranthan-kharak-trek/7.jpg"]'::jsonb
WHERE id = 'c332d290-cd96-4e04-886a-319364700d2a'::uuid;

-- [Panchachuli Base Camp Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panchachuli-base-camp-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panchachuli-base-camp-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panchachuli-base-camp-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panchachuli-base-camp-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panchachuli-base-camp-trek/4.webp", "https://thecrazymountaineers.com/images/packages/20/gallery/panchachuli-base-camp-trek2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panchachuli-base-camp-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panchachuli-base-camp-trek/7.jpg"]'::jsonb
WHERE id = '8c3ebcfb-1309-44e5-af40-40bf4f1a2069'::uuid;

-- [Namik Glacier Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/namik-glacier-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/namik-glacier-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/namik-glacier-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/namik-glacier-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/namik-glacier-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/namik-glacier-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/namik-glacier-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/namik-glacier-trek/7.jpg"]'::jsonb
WHERE id = 'f1326cdd-5b61-410c-a358-2dd73119eeed'::uuid;

-- [Milam Glacier Trek]
UPDATE public.trips SET
    image_url = 'https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/78fc1f8c-9ffe-4b58-9bc3-dc9660a8bcd3.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/milam-glacier-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/milam-glacier-trek/2.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=10158971928588336", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/milam-glacier-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/milam-glacier-trek/5.webp", "/optimized-media/adiKailash-1-1-15.webp", "https://media1.thrillophilia.com/filestore/r2dpqzxv9ar9s7wyvkjrigh4da88_Milam Glacier Trek.jpg"]'::jsonb
WHERE id = 'f21faa4c-c9cd-43f0-948b-1ed6ea69799c'::uuid;

-- [Dodital Trek]
UPDATE public.trips SET
    image_url = 'https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/3e99e23d-6cf2-4f65-8590-9c4682fc0cba.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dodital-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dodital-trek/2.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=4374776942618852", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dodital-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dodital-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dodital-trek/6.webp"]'::jsonb
WHERE id = '03a65d59-2622-41d9-bf55-7be9038bd239'::uuid;

-- [Panwali Kantha Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panwali-kantha-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panwali-kantha-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panwali-kantha-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panwali-kantha-trek/3.jpg", "https://www.wanderinman.com/assets/expeditions/5/Dayara Bugyal Wanderin Man Adventures.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panwali-kantha-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panwali-kantha-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panwali-kantha-trek/7.webp"]'::jsonb
WHERE id = '7cb49ab5-9bfb-470e-babc-979ac18ad698'::uuid;

-- [Bagji Bugyal Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagji-bugyal-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagji-bugyal-trek/1.webp", "https://www.wanderinman.com/assets/expeditions/119/Bagji Bugyal Trek Wanderin Man Adventures.png", "https://www.wanderinman.com/assets/expeditions/1/Audens Col Expedition Wanderin Man Adventures.png", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=121797949294948", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bagji-bugyal-trek/5.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=121797722628304"]'::jsonb
WHERE id = '8327612d-9062-4c54-9e06-2d81799ee54c'::uuid;

-- [Mukta top Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/mukta-top-trek/cover.webp',
    images = '["https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=2188047964804370", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=10156894698899044", "https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/a3e82953-9a25-4f2a-b932-ac283f3fa37f.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/mukta-top-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/mukta-top-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/mukta-top-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/mukta-top-trek/7.jpg"]'::jsonb
WHERE id = '4c64b733-ce8a-4ea1-b5bb-5103f250a745'::uuid;

-- [Aanchal Top Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/aanchal-top-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/aanchal-top-trek/1.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=9132076183478601", "https://m.travelchardham.com/sites/default/files/2025-10/Surya Top Summit.jpg", "https://m.travelchardham.com/sites/default/files/2025-10/Surya Top Trek images.jpg"]'::jsonb
WHERE id = '367dd1ae-422f-4e87-a1b1-7801132a0e97'::uuid;

-- [Black Peak Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/black-peak-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/black-peak-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/black-peak-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/black-peak-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/black-peak-trek/4.jpg", "https://i0.wp.com/terranovaadventure.com/wp-content/uploads/2024/05/FB_IMG_1715007573022.jpg?resize=800,800&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/black-peak-trek/6.webp"]'::jsonb
WHERE id = '6fedba9b-b1e4-4b5d-9821-c806afdcc259'::uuid;

-- [Ali Bedni Bugyal Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ali-bedni-bugyal-trek/cover.jpg',
    images = '["https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=5710889382285751", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ali-bedni-bugyal-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ali-bedni-bugyal-trek/3.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=853589711778603"]'::jsonb
WHERE id = '882265d2-cdc3-4816-a404-dfc68e4daabd'::uuid;

-- [Pindari Glacier Trek]
UPDATE public.trips SET
    image_url = 'https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/5c28f07b-5a04-460d-85b9-db2687ec2464.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pindari-glacier-trek/1.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pindari-glacier-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pindari-glacier-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pindari-glacier-trek/4.jpg", "https://i0.wp.com/renokadventures.com/wp-content/uploads/2025/09/pindari-glacier-main.jpeg?fit=4000,1800&ssl=1", "https://i0.wp.com/theroutecause.com/wp-content/uploads/2018/01/Pindari-Glacier-Trek-13.jpg?resize=1170,780&ssl=1", "https://i0.wp.com/theroutecause.com/wp-content/uploads/2018/01/Pindari-Glacier-Trek-28.jpg?resize=1170,827&ssl=1"]'::jsonb
WHERE id = '00f20354-aa3c-4d3e-9dfb-f4689294e694'::uuid;

-- [Sunderdhunga Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sunderdhunga-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sunderdhunga-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sunderdhunga-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sunderdhunga-trek/3.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1252380725768747", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sunderdhunga-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sunderdhunga-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sunderdhunga-trek/7.webp"]'::jsonb
WHERE id = '79d892ab-3441-4f12-8c17-f4a867652aa6'::uuid;

-- [Lamkhaga Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lamkhaga-pass-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lamkhaga-pass-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lamkhaga-pass-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lamkhaga-pass-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lamkhaga-pass-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lamkhaga-pass-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lamkhaga-pass-trek/6.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1542903162512508"]'::jsonb
WHERE id = 'a987445d-3783-4814-8e31-49bedf59b152'::uuid;

-- [Auden' Col Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/auden-col-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/auden-col-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/auden-col-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/auden-col-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/auden-col-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/auden-col-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/auden-col-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/auden-col-trek/7.jpg"]'::jsonb
WHERE id = 'ca943333-74c8-40a4-9026-e386636f95cc'::uuid;

-- [Kalindi Khal Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kalindi-khal-trek/cover.webp',
    images = '["https://whitemagicadventure.com/sites/default/files/trip_images/WhatsApp Image 2024-06-07 at 6.33.05 PM.jpeg", "https://whitemagicadventure.com/sites/default/files/tripmain/Screenshot 2023-12-06 at 7.39.30 AM.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kalindi-khal-trek/3.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=10208997032721651"]'::jsonb
WHERE id = '7c599a2a-0af2-4323-85af-573127c2a7f4'::uuid;

-- [Borasu Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/borasu-pass-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/borasu-pass-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/borasu-pass-trek/2.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=10156725422258413", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/borasu-pass-trek/4.jpg"]'::jsonb
WHERE id = '5844a861-dd5d-4435-a74b-4e2530750e4c'::uuid;

-- [Kedartal Trek Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedartal-trek-yatra/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedartal-trek-yatra/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedartal-trek-yatra/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedartal-trek-yatra/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedartal-trek-yatra/4.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedartal-trek-yatra/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedartal-trek-yatra/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedartal-trek-yatra/7.webp"]'::jsonb
WHERE id = 'f013891a-6149-4351-9857-ad8a3592a1b7'::uuid;

-- [Gaumukh Tapovan Trek Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gaumukh-tapovan-trek-yatra/cover.webp',
    images = '["https://himalayandreamtreks.in/wp-content/uploads/2026/04/Gaumukh.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gaumukh-tapovan-trek-yatra/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gaumukh-tapovan-trek-yatra/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gaumukh-tapovan-trek-yatra/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gaumukh-tapovan-trek-yatra/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/gaumukh-tapovan-trek-yatra/6.jpg"]'::jsonb
WHERE id = '8dccafd9-77f6-4afd-b758-6b01d7afb302'::uuid;

-- [Madmaheshwar Trek Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/madmaheshwar-trek-yatra/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/madmaheshwar-trek-yatra/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/madmaheshwar-trek-yatra/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/madmaheshwar-trek-yatra/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/madmaheshwar-trek-yatra/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/madmaheshwar-trek-yatra/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/madmaheshwar-trek-yatra/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/madmaheshwar-trek-yatra/7.webp"]'::jsonb
WHERE id = '3e67b827-d4dd-4a3f-8841-a96320b55256'::uuid;

-- [Rudranath Trek Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rudranath-trek-yatra/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rudranath-trek-yatra/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rudranath-trek-yatra/2.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1439842137932695", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rudranath-trek-yatra/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rudranath-trek-yatra/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rudranath-trek-yatra/6.jpg"]'::jsonb
WHERE id = '56be1ebf-0fbb-45c4-b49d-02d78947a12a'::uuid;

-- [Kalpeshwar Trek Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kalpeshwar-trek-yatra/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kalpeshwar-trek-yatra/1.jpg", "https://i0.wp.com/theroutecause.com/wp-content/uploads/2022/08/Kalpeshwar-Trek-11.jpg?resize=1170,780&ssl=1", "https://i0.wp.com/theroutecause.com/wp-content/uploads/2022/08/Kalpeshwar-Trek-1.jpg?resize=1170,780&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kalpeshwar-trek-yatra/4.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kalpeshwar-trek-yatra/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kalpeshwar-trek-yatra/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kalpeshwar-trek-yatra/7.jpg"]'::jsonb
WHERE id = '8843bcd7-6c5a-4f2c-aafd-3600fa4cee1a'::uuid;

-- [Kedarnath Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarnath-yatra/cover.webp',
    images = '["https://newsonair.gov.in/wp-content/uploads/2024/05/kedarnath-yatra-by-road.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarnath-yatra/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarnath-yatra/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarnath-yatra/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarnath-yatra/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kedarnath-yatra/6.jpg", "https://c.ndtvimg.com/2025-05/v2qbvkis_kedarnath_625x300_02_May_25.jpeg?im=FeatureCrop,algorithm=dnn,width=1200,height=738"]'::jsonb
WHERE id = '1f519172-43e5-4a51-a95c-1acabe5fbbde'::uuid;

-- [Badrinath Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/badrinath-yatra/cover.webp',
    images = '["/api/uploads/blogdetail/file-1773659674529.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/badrinath-yatra/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/badrinath-yatra/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/badrinath-yatra/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/badrinath-yatra/5.jpg", "https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/0329ffa8-dc60-413b-a51a-bba004ff0272.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/badrinath-yatra/7.webp"]'::jsonb
WHERE id = '97f2f1f7-f36e-4106-9c48-59796f40b474'::uuid;

-- [Do Dham Yatra (GANGOTRI AND YAMUNOTRI)]
UPDATE public.trips SET
    image_url = 'https://www.chardhamyatratravel.com/wp-content/uploads/2016/12/do-dham-gangotri-yamunotri-yatra-big-min-1.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-gangotri-and-yamunotri/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-gangotri-and-yamunotri/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-gangotri-and-yamunotri/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-gangotri-and-yamunotri/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-gangotri-and-yamunotri/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-gangotri-and-yamunotri/6.jpg", "https://www.chardhamyatratravel.com/wp-content/uploads/2016/12/do-dham-gangotri-yamunotri-yatra-big-min-1.jpg"]'::jsonb
WHERE id = '5cd433d9-20a9-4abd-bdd5-209a76791605'::uuid;

-- [Do Dham Yatra (KEDARNATH AND BADRINATH)]
UPDATE public.trips SET
    image_url = 'https://www.chardhamyatratravel.com/wp-content/uploads/2016/12/do-dham-badrinath-kedarnath-yatra-big-min-1.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-kedarnath-and-badrinath/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-kedarnath-and-badrinath/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-kedarnath-and-badrinath/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-kedarnath-and-badrinath/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-kedarnath-and-badrinath/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/do-dham-yatra-kedarnath-and-badrinath/6.jpg"]'::jsonb
WHERE id = '631ed1ac-a8f3-4058-9c98-8989c941999f'::uuid;

-- [Char Dham Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/char-dham-yatra/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/char-dham-yatra/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/char-dham-yatra/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/char-dham-yatra/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/char-dham-yatra/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/char-dham-yatra/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/char-dham-yatra/6.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=649514164876245"]'::jsonb
WHERE id = '1dd94e7b-723d-4922-ab65-37f9a1314e0b'::uuid;

-- [Adi Kailash Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/adi-kailash-yatra/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/adi-kailash-yatra/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/adi-kailash-yatra/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/adi-kailash-yatra/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/adi-kailash-yatra/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/adi-kailash-yatra/5.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/adi-kailash-yatra/6.webp"]'::jsonb
WHERE id = '99fa1016-6e6c-4370-87fa-d0ff86f9be50'::uuid;

-- [Panch Kedar Yatra]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panch-kedar-yatra/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panch-kedar-yatra/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panch-kedar-yatra/2.webp", "https://himalayandreamtreks.in/wp-content/uploads/2025/11/Badrinath-temple.webp", "https://tsprodimages.s3.ap-south-1.amazonaws.com/pexels/16660010", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panch-kedar-yatra/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panch-kedar-yatra/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/panch-kedar-yatra/7.webp"]'::jsonb
WHERE id = '9183c6f9-2c30-4b87-a2bd-42a9a5a8e563'::uuid;

-- [Hampta Pass & Chandratal Lake Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/hampta-pass-chandratal-lake-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/hampta-pass-chandratal-lake-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/hampta-pass-chandratal-lake-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/hampta-pass-chandratal-lake-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/hampta-pass-chandratal-lake-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/hampta-pass-chandratal-lake-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/hampta-pass-chandratal-lake-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/hampta-pass-chandratal-lake-trek/7.webp"]'::jsonb
WHERE id = '718ea1d0-1808-48cb-92d7-83946aca08c1'::uuid;

-- [Buran Ghati Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/buran-ghati-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/buran-ghati-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/buran-ghati-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/buran-ghati-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/buran-ghati-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/buran-ghati-trek/5.webp"]'::jsonb
WHERE id = '1fb0def2-52c4-479e-ad57-07ad02903c72'::uuid;

-- [Rupin Pass trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rupin-pass-trek/cover.webp',
    images = '["https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1561419246017946", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rupin-pass-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rupin-pass-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rupin-pass-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rupin-pass-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rupin-pass-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rupin-pass-trek/7.jpg"]'::jsonb
WHERE id = 'fb8265fa-7665-4e57-b576-cfdfac0eb5df'::uuid;

-- [Sar Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sar-pass-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sar-pass-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sar-pass-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sar-pass-trek/3.webp", "https://techpath.blob.core.windows.net/global-events-travels/treks/20260428_202001_ec7164c7.webp?se=2027-04-28T14:50:03Z&sp=r&sv=2026-02-06&sr=b&sig=uZGnJheFtR0Nggizv54fN+YA3GpaRQrKVSK/bvnNlpI=", "x-raw-image:///9b20f87abcf682e6fdb19f676f4ab74b12b842011dfe861a4ff6132b009f1803", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sar-pass-trek/6.png"]'::jsonb
WHERE id = '0241b41b-1b52-4f37-b0db-7a1b1e253cc4'::uuid;

-- [Bhrigu Lake Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bhrigu-lake-trek/cover.png',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bhrigu-lake-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bhrigu-lake-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bhrigu-lake-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bhrigu-lake-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/bhrigu-lake-trek/5.jpg"]'::jsonb
WHERE id = '6341d1b2-308a-4b9a-a5fe-42125e5cd0a6'::uuid;

-- [Beas Kund Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/beas-kund-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/beas-kund-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/beas-kund-trek/2.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/beas-kund-trek/3.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/beas-kund-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/beas-kund-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/beas-kund-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/beas-kund-trek/7.avif"]'::jsonb
WHERE id = '8395b500-e613-4669-949a-a7a80362f300'::uuid;

-- [Pin Parwati Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pin-parwati-pass-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pin-parwati-pass-trek/1.jpg", "https://travelandtrek.com/wp-content/uploads/2022/09/Pin-parvati-pass-trek-india-sun-800.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pin-parwati-pass-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pin-parwati-pass-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pin-parwati-pass-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pin-parwati-pass-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/pin-parwati-pass-trek/7.webp"]'::jsonb
WHERE id = '8a7847f9-a5af-462c-bb6f-626f389c7da6'::uuid;

-- [Kanamo Peak Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanamo-peak-trek/cover.png',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanamo-peak-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanamo-peak-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanamo-peak-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanamo-peak-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanamo-peak-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanamo-peak-trek/6.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanamo-peak-trek/7.jpg"]'::jsonb
WHERE id = '87e70a4c-afde-40c6-b115-1ed328fe216d'::uuid;

-- [Friendship Peak Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/friendship-peak-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/friendship-peak-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/friendship-peak-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/friendship-peak-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/friendship-peak-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/friendship-peak-trek/5.png"]'::jsonb
WHERE id = 'a9d53bc0-0bca-4f5a-8fdf-f16c59d1e329'::uuid;

-- [Parang La Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/parang-la-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/parang-la-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/parang-la-trek/2.jpg", "https://whitemagicadventure.com/sites/default/files/trip_images/IMG_0929 (Copy).JPG", "https://i0.wp.com/terranovaadventure.com/wp-content/uploads/2024/03/Photo1-1.jpg?resize=636,426&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/parang-la-trek/5.jpg", "https://www.wanderinman.com/assets/expeditions/85/Parang La trek with wanderin man adventures.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/parang-la-trek/7.webp"]'::jsonb
WHERE id = 'b90ddc85-f7d8-47d4-b85d-c551e91a8b26'::uuid;

-- [Triund Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/triund-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/triund-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/triund-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/triund-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/triund-trek/4.jpg", "https://media1.thrillophilia.com/filestore/upku8nboo69gwpqkt5dpj2jek3oz_triund trek 3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/triund-trek/6.webp"]'::jsonb
WHERE id = '0abe5bf7-fa2a-40be-808e-d88b627627ba'::uuid;

-- [Kareri lake Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kareri-lake-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kareri-lake-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kareri-lake-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kareri-lake-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kareri-lake-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kareri-lake-trek/5.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kareri-lake-trek/6.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kareri-lake-trek/7.webp"]'::jsonb
WHERE id = '0cda7d8f-9988-405b-9f53-53c400037a5f'::uuid;

-- [Indrahar Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/indrahar-pass-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/indrahar-pass-trek/1.jpg", "https://upload.wikimedia.org/wikipedia/commons/2/20/Looking_up_to_the_Indrahar_Pass_(22356846090).jpg?utm_source=en.wikipedia.org&utm_campaign=index&utm_content=original", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/indrahar-pass-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/indrahar-pass-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/indrahar-pass-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/indrahar-pass-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/indrahar-pass-trek/7.webp"]'::jsonb
WHERE id = '2e5fe5d1-1f25-4299-b978-28f0a6dff928'::uuid;

-- [Kashmir Great Lakes Tour]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kashmir-great-lakes-tour/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kashmir-great-lakes-tour/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kashmir-great-lakes-tour/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kashmir-great-lakes-tour/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kashmir-great-lakes-tour/4.webp", "https://i0.wp.com/travelshoebum.com/wp-content/uploads/2017/04/dsc_0046.jpg?resize=1200,795&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kashmir-great-lakes-tour/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kashmir-great-lakes-tour/7.avif"]'::jsonb
WHERE id = 'ca839909-52f7-4e85-9c9b-e9f006cf4c3a'::uuid;

-- [Minkiani Pss Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/minkiani-pss-trek/cover.webp',
    images = '["https://cdn.prod.website-files.com/680c6fd1c908980b8db7c4f0/680c6fd1c908980b8db7c79e_Minkiani Pass 3-2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/minkiani-pss-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/minkiani-pss-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/minkiani-pss-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/minkiani-pss-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/minkiani-pss-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/minkiani-pss-trek/7.jpg"]'::jsonb
WHERE id = '9bafc8a7-d446-4405-8f9f-40c175ec10d2'::uuid;

-- [Lam Dal Lake Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lam-dal-lake-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lam-dal-lake-trek/1.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lam-dal-lake-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lam-dal-lake-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lam-dal-lake-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lam-dal-lake-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lam-dal-lake-trek/6.webp"]'::jsonb
WHERE id = 'a610d500-fb9f-499e-af34-c27fd1834015'::uuid;

-- [Prashar Lake Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/prashar-lake-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/prashar-lake-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/prashar-lake-trek/2.avif", "https://www.trekatribe.com/uploads/tour/features/00Thumbnail prashkr-1759143502.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/prashar-lake-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/prashar-lake-trek/5.avif", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=898630949584897"]'::jsonb
WHERE id = '10b93079-3840-4f4c-bb3c-7eafe9832123'::uuid;

-- [Chandrakhani Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chandrakhani-pass-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chandrakhani-pass-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chandrakhani-pass-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chandrakhani-pass-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chandrakhani-pass-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chandrakhani-pass-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chandrakhani-pass-trek/6.webp"]'::jsonb
WHERE id = '0b8e0387-3d63-4610-9dda-d0714833b090'::uuid;

-- [Deo Tibba Base Camp Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deo-tibba-base-camp-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deo-tibba-base-camp-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deo-tibba-base-camp-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deo-tibba-base-camp-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deo-tibba-base-camp-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deo-tibba-base-camp-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deo-tibba-base-camp-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/deo-tibba-base-camp-trek/7.webp"]'::jsonb
WHERE id = '97e8342c-ca6a-4d03-9bf5-1c7ae560fb8d'::uuid;

-- [Kheerganga Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kheerganga-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kheerganga-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kheerganga-trek/2.webp", "https://i0.wp.com/travelshoebum.com/wp-content/uploads/2017/04/dsc_5698.jpg?resize=1200,1812&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kheerganga-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kheerganga-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kheerganga-trek/6.jpg", "https://i0.wp.com/shashishanbhag.com/wp-content/uploads/2020/06/Featured-Image-1.jpg?fit=1024,768&ssl=1"]'::jsonb
WHERE id = 'de485113-1061-4c80-9271-a23dbdcb4d44'::uuid;

-- [Tosh Valley Trek]
UPDATE public.trips SET
    image_url = 'https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/b7c228a5-95fb-4a89-88a7-a0564eea2c46.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tosh-valley-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tosh-valley-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tosh-valley-trek/3.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=3705829129718851", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tosh-valley-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tosh-valley-trek/6.jpg"]'::jsonb
WHERE id = '52e87f45-7d98-46b2-a069-f4a6e317a8ea'::uuid;

-- [Grahan Village Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/grahan-village-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/grahan-village-trek/1.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1301288625364344", "https://i0.wp.com/esotericperceptions.wordpress.com/wp-content/uploads/2017/03/thunja-village.jpg?w=561&h=320&ssl=1", "https://i0.wp.com/travelshoebum.com/wp-content/uploads/2018/05/dsc_7513.jpg?fit=4928,3264&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/grahan-village-trek/5.png", "https://offroadtravellers.com/img/grahan.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/grahan-village-trek/7.jpg"]'::jsonb
WHERE id = '6c6e0839-3024-4fee-bf42-52af91f31b7a'::uuid;

-- [Miyar Valley Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/miyar-valley-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/miyar-valley-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/miyar-valley-trek/2.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=645252720982820", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/miyar-valley-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/miyar-valley-trek/5.jpg"]'::jsonb
WHERE id = '04be97bf-199d-44dc-a1eb-bf3fb684778c'::uuid;

-- [Manali Trek/Tour]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/manali-trek-tour/cover.png',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/manali-trek-tour/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/manali-trek-tour/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/manali-trek-tour/3.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/manali-trek-tour/4.avif", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=476168243215016", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/manali-trek-tour/6.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/manali-trek-tour/7.avif"]'::jsonb
WHERE id = '0ebca2e6-3672-41f7-aa36-b5f11e8d33d9'::uuid;

-- [Trasar Marsar Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/trasar-marsar-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/trasar-marsar-trek/1.webp", "https://i0.wp.com/trekkashmir.com/wp-content/uploads/2026/05/f6762-lidderwat-valley.jpg?resize=1024,681&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/trasar-marsar-trek/3.jpg", "https://yuvashakti.org/public/storage/treks/images/1770614377_Tarsar Marsar 2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/trasar-marsar-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/trasar-marsar-trek/6.webp"]'::jsonb
WHERE id = '03f4f6fd-52f7-4003-894e-c1f163289b14'::uuid;

-- [Warwan Valley Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/warwan-valley-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/warwan-valley-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/warwan-valley-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/warwan-valley-trek/3.jpg", "https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/ab8ee4a8-29f1-4216-828a-27659043169e.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/warwan-valley-trek/5.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=4100077776976477", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/warwan-valley-trek/7.jpg"]'::jsonb
WHERE id = '1b6ec5b9-b9cf-49f9-8b5d-61c2d3cb2ae0'::uuid;

-- [Tulian Lake Trek]
UPDATE public.trips SET
    image_url = 'https://himalayanbird.com/wp-content/uploads/2023/11/Tulian.jpg',
    images = '["https://himalayanbird.com/wp-content/uploads/2023/11/1700654616207-225x300.webp", "https://himalayanbird.com/wp-content/uploads/elementor/thumbs/Tulian-Trek-qfvu9tvv17a7mkqu5espnie5akjxndmjvojwvdg1no.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tulian-lake-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tulian-lake-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tulian-lake-trek/5.jpg", "/images/treks/tulian-trek/tulian-trek4.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tulian-lake-trek/7.jpg"]'::jsonb
WHERE id = 'a946fd08-192e-48ce-892b-81d5ed739595'::uuid;

-- [Kolahoi Glacier Trek]
UPDATE public.trips SET
    image_url = 'https://i0.wp.com/alpinelakestrek.com/wp-content/uploads/2025/07/88e89-satlangen-kolahoi-base-camp.jpg?ssl=1',
    images = '["https://i0.wp.com/alpinelakestrek.com/wp-content/uploads/2025/07/c17ce-pahalgam-to-kolahoi-glacier.jpg?ssl=1", "https://dq1q7qkthxkc0.cloudfront.net/UpdatedMedia/651cc57e-4070-48b5-8950-c0ef18a6eae6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kolahoi-glacier-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kolahoi-glacier-trek/4.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kolahoi-glacier-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kolahoi-glacier-trek/6.jpg", "https://img77.uenicdn.com/image/upload/v1620283461/business/21dd1dc6-63e3-416b-862d-b6e798e6b43d.webp"]'::jsonb
WHERE id = 'acc8f247-20bc-46f4-9c25-d683be931615'::uuid;

-- [Doodhpathri Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/doodhpathri-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/doodhpathri-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/doodhpathri-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/doodhpathri-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/doodhpathri-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/doodhpathri-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/doodhpathri-trek/6.jpg"]'::jsonb
WHERE id = 'e777ec13-9c8f-47ac-b717-e6bb9dca329e'::uuid;

-- [Goechala - Dzongri Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-dzongri-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-dzongri-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-dzongri-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-dzongri-trek/3.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=804904098095825", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-dzongri-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-dzongri-trek/6.jpg"]'::jsonb
WHERE id = '053e72d8-bd05-4bc2-8ec1-b013ccd5a10b'::uuid;

-- [Nundkol Gangbal Trek]
UPDATE public.trips SET
    image_url = 'https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1896773530452361',
    images = '["https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1896773530452361", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=2930275927096166", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nundkol-gangbal-trek/3.webp", "https://himalayanbird.com/wp-content/uploads/2022/03/DSC_0110-1-768x512.jpg", "/images/treks/gangbal-trek/gangbal-trek1.png", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/nundkol-gangbal-trek/6.avif", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=3005478989529146"]'::jsonb
WHERE id = '8810e49a-695e-4988-a253-cebfaa6c3cb6'::uuid;

-- [ladakh bike rides/Tours 6D/5N]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-6d-5n/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-6d-5n/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-6d-5n/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-6d-5n/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-6d-5n/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-6d-5n/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-6d-5n/6.webp", "https://api.aahvan.com/Images/Package/20186/Ladakh profile 1.jpg"]'::jsonb
WHERE id = '2d07ebd7-8075-4734-8b6f-dcf5bdc6c4aa'::uuid;

-- [ladakh bike rides/Tours 7D/6N]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-7d-6n/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-7d-6n/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-7d-6n/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-7d-6n/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-7d-6n/4.webp", "https://api.aahvan.com/Images/Package/20139/Ladakh Profile 07.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-7d-6n/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-7d-6n/7.jpg"]'::jsonb
WHERE id = '762a7c71-20ed-48e3-99cf-faf2d5109bd4'::uuid;

-- [ladakh bike rides/Tours 8D/7N]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-8d-7n/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-8d-7n/1.webp", "https://api.aahvan.com/Images/Package/20139/Ladakh Profile 07.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-8d-7n/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-8d-7n/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-8d-7n/5.jpg", "/images/LL2.jpg", "https://www.peacockholidays.in/upload/tour/product-featured2-4ed4598833fd0c3f7db1c5e8f1553e25.jpg"]'::jsonb
WHERE id = '9c7540b1-7d36-45b2-80b6-c8154e87334a'::uuid;

-- [ladakh bike rides/Tours 9D/8N]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-9d-8n/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-9d-8n/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-9d-8n/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-9d-8n/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-9d-8n/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-9d-8n/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-9d-8n/6.webp", "https://api.aahvan.com/Images/Package/20186/Ladakh profile 1.jpg"]'::jsonb
WHERE id = 'a7b77754-8d78-452f-aeff-f7883d7b727b'::uuid;

-- [ladakh bike rides/Tours 10D/9N]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-10d-9n/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-10d-9n/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-10d-9n/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-10d-9n/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-10d-9n/4.webp", "https://api.aahvan.com/Images/Package/20139/Ladakh Profile 07.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-10d-9n/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-10d-9n/7.jpg"]'::jsonb
WHERE id = '8cab2b27-18a8-4689-93e5-0fdae611ddec'::uuid;

-- [ladakh bike rides/Tours 11D/10N]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-11d-10n/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-11d-10n/1.webp", "https://api.aahvan.com/Images/Package/20139/Ladakh Profile 07.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-11d-10n/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-11d-10n/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/ladakh-bike-rides-tours-11d-10n/5.jpg", "/images/LL2.jpg", "https://www.peacockholidays.in/upload/tour/product-featured2-4ed4598833fd0c3f7db1c5e8f1553e25.jpg"]'::jsonb
WHERE id = '123b770e-6d65-4228-a89f-62be35fbe818'::uuid;

-- [Chadar Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chadar-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chadar-trek/1.jpg", "https://upload.wikimedia.org/wikipedia/commons/5/58/Chadar-Zanskar.jpg?utm_source=en.wikipedia.org&utm_campaign=index&utm_content=original", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chadar-trek/3.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=3945142059120889", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/chadar-trek/5.jpg"]'::jsonb
WHERE id = '3ba329c4-70c7-4893-a27a-96c98c13ca32'::uuid;

-- [Markha Valley Trek]
UPDATE public.trips SET
    image_url = 'https://i0.wp.com/www.markhorrell.com/wp-content/uploads/trail-from-hankar.jpg?fit=1200,900&ssl=1',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/markha-valley-trek/1.jpg", "https://www.muchbetteradventures.com/magazine/content/images/2024/05/spituk-gompa-leh.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/markha-valley-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/markha-valley-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/markha-valley-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/markha-valley-trek/6.jpg"]'::jsonb
WHERE id = '89491473-610c-49e9-8d6e-a805e4dc5a83'::uuid;

-- [Kang Yatse- I]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-i/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-i/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-i/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-i/3.png", "/images/expeditions/6000m/Kangyatse_1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-i/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-i/6.jpg"]'::jsonb
WHERE id = 'c3d3fed0-b06a-472b-836d-78cfa172a5b3'::uuid;

-- [Kang Yatse- II]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-ii/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-ii/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-ii/2.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-ii/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-ii/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kang-yatse-ii/5.webp"]'::jsonb
WHERE id = '4104075b-3cc4-4448-8b2b-a757715b2c5c'::uuid;

-- [Goechala Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-trek/3.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=10159291765624044", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/goechala-trek/6.webp"]'::jsonb
WHERE id = 'f1086018-9065-4a5f-9f79-9b3dd60be526'::uuid;

-- [Dzongri Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dzongri-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dzongri-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dzongri-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dzongri-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dzongri-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dzongri-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dzongri-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/dzongri-trek/7.jpg"]'::jsonb
WHERE id = '681e8405-4a15-4239-98b1-607199a43b61'::uuid;

-- [Singalila Pass Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/singalila-pass-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/singalila-pass-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/singalila-pass-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/singalila-pass-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/singalila-pass-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/singalila-pass-trek/5.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1314785339334120"]'::jsonb
WHERE id = 'dd204d1b-f9ac-467d-83c4-9ee83295d8bc'::uuid;

-- [Sandakphu Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sandakphu-trek/cover.png',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sandakphu-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sandakphu-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sandakphu-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sandakphu-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sandakphu-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/sandakphu-trek/6.webp"]'::jsonb
WHERE id = 'e59718b2-8540-4199-9304-22f9aee1ba02'::uuid;

-- [Green Lake Trek]
UPDATE public.trips SET
    image_url = 'https://sikkimtourism.org/wp-content/uploads/2022/06/Green-Lake-sikkim.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/green-lake-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/green-lake-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/green-lake-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/green-lake-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/green-lake-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/green-lake-trek/6.jpg", "https://res.klook.com/images/w_1200,h_630,c_fill,q_65/w_80,x_15,y_15,g_south_west,l_Klook_water_br_trans_yhcmh3/activities/hf3q2j68gmla0yvshxrl/Kathmandu Tilicho & Green Lake Multi-Day Private Tour.jpg"]'::jsonb
WHERE id = '0b6e1d09-9287-4330-8cf9-6b9ce10c596b'::uuid;

-- [Kanchenjunga Base Camp Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanchenjunga-base-camp-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanchenjunga-base-camp-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanchenjunga-base-camp-trek/2.webp", "https://i0.wp.com/app.magicalnepal.com/media/5130/kanchenjunga-north-base-camp-trek-review-2026-07-19-1.jpg?w=800&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanchenjunga-base-camp-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanchenjunga-base-camp-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanchenjunga-base-camp-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kanchenjunga-base-camp-trek/7.jpg"]'::jsonb
WHERE id = '20f0e24a-96f2-44c3-b016-00827103502d'::uuid;

-- [Kasturi Orar Round Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-orar-round-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-orar-round-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-orar-round-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-orar-round-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-orar-round-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-orar-round-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-orar-round-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-orar-round-trek/7.jpg"]'::jsonb
WHERE id = '31a5da7c-0f60-4e0a-b98c-7243b2cbbc5d'::uuid;

-- [Lhaba Tarum Tsachu Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lhaba-tarum-tsachu-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lhaba-tarum-tsachu-trek/1.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=36651197754527384", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=631090502032343", "http://www.east-himalaya.com/flashphotos/photos/5e1179bb216ea8c81e6eb87ebdd03105.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lhaba-tarum-tsachu-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lhaba-tarum-tsachu-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/lhaba-tarum-tsachu-trek/7.webp"]'::jsonb
WHERE id = 'cbe114b2-1ada-4301-9a2a-9b6f6b679ad4'::uuid;

-- [Phoktey Dara trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phoktey-dara-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phoktey-dara-trek/1.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=2051953011731340", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phoktey-dara-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phoktey-dara-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phoktey-dara-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phoktey-dara-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/phoktey-dara-trek/7.webp"]'::jsonb
WHERE id = '0d94b07d-5b5a-4ec6-8b53-5a2e10aecc19'::uuid;

-- [Rhododendron Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rhododendron-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rhododendron-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rhododendron-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rhododendron-trek/3.webp", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1284008016420937", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1415904353902770", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rhododendron-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/rhododendron-trek/7.jpg"]'::jsonb
WHERE id = '46e568dc-e82f-45bc-b41a-4d6b0879b968'::uuid;

-- [Barsey Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/barsey-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/barsey-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/barsey-trek/2.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/barsey-trek/3.jpg", "https://travelgangtok.com/storage/Aggi5v764Cyp5sRpaPd1bXXBYYWReRPo45iYIBpu.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/barsey-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/barsey-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/barsey-trek/7.webp"]'::jsonb
WHERE id = 'f87e2912-8c82-48dc-ba7a-5f1454530bdc'::uuid;

-- [Varsey--Hilley Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/varsey-hilley-trek/cover.avif',
    images = '["https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1773594282966983", "https://travelgangtok.com/storage/634/01J7A81Z13EYNVMW1Y9E4F65TH.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/varsey-hilley-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/varsey-hilley-trek/4.avif", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=550274880445403", "https://i0.wp.com/terranovaadventure.com/wp-content/uploads/2024/05/FB_IMG_1714588670202.jpg?resize=636,426&ssl=1", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/varsey-hilley-trek/7.avif"]'::jsonb
WHERE id = 'b06d044c-4fed-468b-8efd-92939a13ac01'::uuid;

-- [Tholung Monastery Trek]
UPDATE public.trips SET
    image_url = 'https://www.harishkapadia.com/wp-content/uploads/2020/10/Kone-Khang-peak-North-Sikkim.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tholung-monastery-trek/1.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tholung-monastery-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tholung-monastery-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tholung-monastery-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tholung-monastery-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tholung-monastery-trek/6.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tholung-monastery-trek/7.webp"]'::jsonb
WHERE id = '1f76d539-90bf-4bfe-bf03-28103f37959f'::uuid;

-- [Yuksom Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/yuksom-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/yuksom-trek/1.jpg", "https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=1175043351299160", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/yuksom-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/yuksom-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/yuksom-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/yuksom-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/yuksom-trek/7.webp"]'::jsonb
WHERE id = 'f112541d-60ee-48c2-a205-55c8af08e09c'::uuid;

-- [Tendong Hill Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tendong-hill-trek/cover.jpg',
    images = '["https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fb/Cherry_Resort_inside_Temi_Tea_Garden,_Namchi,_Sikkim.jpg/1280px-Cherry_Resort_inside_Temi_Tea_Garden,_Namchi,_Sikkim.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo&utm_content=thumbnail", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tendong-hill-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tendong-hill-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tendong-hill-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/tendong-hill-trek/5.webp", "https://s3.eu-west-2.amazonaws.com/tripspell/EXPERIENCE/tinkitam-gangtok/description/0_high"]'::jsonb
WHERE id = 'fb9bd8d1-f6de-4f5b-a613-636b9f51cd23'::uuid;

-- [Maenam Hill Trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/maenam-hill-trek/cover.jpg',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/maenam-hill-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/maenam-hill-trek/2.avif", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/maenam-hill-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/maenam-hill-trek/4.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/maenam-hill-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/maenam-hill-trek/6.jpg"]'::jsonb
WHERE id = '81698885-333b-4648-80b6-fa38a77c6c9f'::uuid;

-- [Kasturi Peak TREK]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-peak-trek/cover.webp',
    images = '["https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-peak-trek/1.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-peak-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-peak-trek/3.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-peak-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-peak-trek/5.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-peak-trek/6.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/kasturi-peak-trek/7.webp"]'::jsonb
WHERE id = '55a08389-b20d-4103-8a91-5ca288ac10f7'::uuid;

-- [Frey's Peak trek]
UPDATE public.trips SET
    image_url = 'https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/frey-s-peak-trek/cover.jpg',
    images = '["https://lookaside.fbsbx.com/lookaside/crawler/media/?media_id=25136703915961356", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/frey-s-peak-trek/2.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/frey-s-peak-trek/3.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/frey-s-peak-trek/4.webp", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/frey-s-peak-trek/5.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/frey-s-peak-trek/6.jpg", "https://xtbrnguknecntvaxtasm.supabase.co/storage/v1/object/public/trek_images/frey-s-peak-trek/7.webp"]'::jsonb
WHERE id = '37c270f8-97b8-4bfc-becc-0372a542a51b'::uuid;

COMMIT;