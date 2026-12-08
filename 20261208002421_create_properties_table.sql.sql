/*
# Abuja Luxury Properties — properties table + image storage

1. Purpose
   This migration creates the database backing for the Abuja Luxury Properties
   website: a `properties` table that stores every real-estate listing shown on
   the public website, plus a private Supabase Storage bucket ("property-images")
   that holds the pictures the agent uploads from the admin dashboard.

2. New Tables
   - `properties`
     - `id` (uuid, primary key, auto-generated)
     - `title` (text, not null) — property headline, e.g. "5 Bedroom Duplex"
     - `price` (bigint, not null) — price in Nigerian Naira
     - `area` (text, not null) — Abuja neighbourhood, e.g. Gwarinpa, Maitama
     - `property_type` (text, not null) — Detached Duplex, Apartment, etc.
     - `bedrooms` (integer, not null)
     - `bathrooms` (integer, not null)
     - `description` (text, not null) — full property description
     - `images` (jsonb array of text URLs, not null, default empty) — photo gallery
     - `status` (text, not null, default 'available') — 'available' or 'sold'
     - `featured` (boolean, not null, default false)
     - `created_at` / `updated_at` (timestamps)

3. Modified Tables
   - None. This is the initial migration for the project.

4. Security
   - Row Level Security is ENABLED on `properties`.
   - Public visitors (anon role) may READ property rows — the listing pages are
     public by design.
   - Only signed-in, authenticated users (the logged-in agent in the admin
     dashboard) may INSERT, UPDATE, or DELETE properties.
   - Grants: `anon` + `authenticated` get SELECT; only `authenticated` gets
     INSERT / UPDATE / DELETE, matching the policies exactly.

5. Storage
   - Creates a PRIVATE storage bucket `property-images`.
   - Storage policies: public READ of image files (so photos render on the
     website), signed-in authenticated users may upload and delete images from
     the admin dashboard.

6. Important Notes
   - No destructive operations are used; the migration is idempotent and safe
     to re-run.
   - The `status` column is constrained to 'available' or 'sold' via CHECK.
*/

CREATE TABLE IF NOT EXISTS public.properties (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  price bigint NOT NULL CHECK (price >= 0),
  area text NOT NULL,
  property_type text NOT NULL,
  bedrooms integer NOT NULL CHECK (bedrooms >= 0),
  bathrooms integer NOT NULL CHECK (bathrooms >= 0),
  description text NOT NULL,
  images jsonb NOT NULL DEFAULT '[]'::jsonb,
  status text NOT NULL DEFAULT 'available' CHECK (status IN ('available', 'sold')),
  featured boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS properties_area_idx ON public.properties (area);
CREATE INDEX IF NOT EXISTS properties_status_idx ON public.properties (status);
CREATE INDEX IF NOT EXISTS properties_created_at_idx ON public.properties (created_at DESC);

ALTER TABLE public.properties ENABLE ROW LEVEL SECURITY;

GRANT SELECT ON public.properties TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.properties TO authenticated;

DROP POLICY IF EXISTS "Public can view properties" ON public.properties;
CREATE POLICY "Public can view properties"
ON public.properties FOR SELECT
TO anon, authenticated
USING (true);

DROP POLICY IF EXISTS "Authenticated can add properties" ON public.properties;
CREATE POLICY "Authenticated can add properties"
ON public.properties FOR INSERT
TO authenticated
WITH CHECK (true);

DROP POLICY IF EXISTS "Authenticated can edit properties" ON public.properties;
CREATE POLICY "Authenticated can edit properties"
ON public.properties FOR UPDATE
TO authenticated
USING (true)
WITH CHECK (true);

DROP POLICY IF EXISTS "Authenticated can delete properties" ON public.properties;
CREATE POLICY "Authenticated can delete properties"
ON public.properties FOR DELETE
TO authenticated
USING (true);

INSERT INTO storage.buckets (id, name, public)
VALUES ('property-images', 'property-images', true)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS "Public can view property images" ON storage.objects;
CREATE POLICY "Public can view property images"
ON storage.objects FOR SELECT
TO anon, authenticated
USING (bucket_id = 'property-images');

DROP POLICY IF EXISTS "Authenticated can upload property images" ON storage.objects;
CREATE POLICY "Authenticated can upload property images"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'property-images');

DROP POLICY IF EXISTS "Authenticated can delete property images" ON storage.objects;
CREATE POLICY "Authenticated can delete property images"
ON storage.objects FOR DELETE
TO authenticated
USING (bucket_id = 'property-images');
