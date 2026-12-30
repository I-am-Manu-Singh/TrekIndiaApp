-- ==============================================================================
-- FIX: Add missing media_urls column to public.reviews (PGRST204)
-- ==============================================================================

ALTER TABLE public.reviews
ADD COLUMN IF NOT EXISTS media_urls JSONB DEFAULT '[]'::jsonb;

-- Force PostgREST to reload the schema cache immediately
NOTIFY pgrst, 'reload schema';

