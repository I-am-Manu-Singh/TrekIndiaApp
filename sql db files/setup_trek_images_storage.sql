-- ==============================================================================
-- SUPABASE STORAGE SETUP: TREK IMAGES BUCKET & POLICIES
-- Matches convention of setup_payment_storage.sql ('payment_proofs')
-- Folder structure inside bucket: <trek-slug>/cover.<ext>, <trek-slug>/1.<ext>, ...
-- ==============================================================================

-- 1. Create the public storage bucket for trek images if it doesn't exist
INSERT INTO storage.buckets (id, name, public)
VALUES ('trek_images', 'trek_images', true)
ON CONFLICT (id) DO UPDATE SET public = true;

-- 2. Drop any previous conflicting policies for trek_images
DROP POLICY IF EXISTS "Public View Trek Images" ON storage.objects;
DROP POLICY IF EXISTS "Admins Upload Trek Images" ON storage.objects;
DROP POLICY IF EXISTS "Admins Update Trek Images" ON storage.objects;
DROP POLICY IF EXISTS "Admins Delete Trek Images" ON storage.objects;

-- 3. Policy: Anyone can view/read trek images
CREATE POLICY "Public View Trek Images"
ON storage.objects FOR SELECT
USING (bucket_id = 'trek_images');

-- 4. Policy: Admins can upload trek images
CREATE POLICY "Admins Upload Trek Images"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (
    bucket_id = 'trek_images' AND
    EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
);

-- 5. Policy: Admins can update/replace trek images
CREATE POLICY "Admins Update Trek Images"
ON storage.objects FOR UPDATE
TO authenticated
USING (
    bucket_id = 'trek_images' AND
    EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
);

-- 6. Policy: Admins can delete trek images
CREATE POLICY "Admins Delete Trek Images"
ON storage.objects FOR DELETE
TO authenticated
USING (
    bucket_id = 'trek_images' AND
    EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
);

