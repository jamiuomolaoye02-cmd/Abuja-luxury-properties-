/*
# Seed six sample properties

1. Purpose
   Inserts the six demo listings shown on the public website: one each in
   Gwarinpa, Wuse 2, Garki, Maitama, Lugbe and Kubwa. Every listing uses real
   stock photography (Pexels) for its gallery.

2. Tables Affected
   - `properties`: inserts 6 rows. Idempotent — each row is only inserted if no
     property with the same title exists yet, so re-running never duplicates.

3. Security
   - No policy changes. Rows inherit the existing table policies: public read,
     authenticated-only writes.

4. Important Notes
   - Prices are in Nigerian Naira and roughly reflect typical asking prices
     for these areas and property sizes.
*/

INSERT INTO public.properties (title, price, area, property_type, bedrooms, bathrooms, description, images, status, featured)
SELECT
  v.title, v.price, v.area, v.property_type, v.bedrooms, v.bathrooms, v.description, v.images::jsonb, 'available', v.featured
FROM (VALUES
  (
    '5 Bedroom Detached Duplex with BQ',
    185000000,
    'Gwarinpa',
    'Detached Duplex',
    5, 6,
    'A stunning fully detached duplex in the heart of Gwarinpa. This executive home features a spacious living room, fitted kitchen with modern cabinets, all rooms en-suite, and a separate boys'' quarter. Sitting on a well-maintained estate with excellent access to 3rd Avenue. Comes with fitted wardrobes, POP ceilings, and ample parking space.',
    '["https://images.pexels.com/photos/8082328/pexels-photo-8082328.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/7174113/pexels-photo-7174113.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8135492/pexels-photo-8135492.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/6585757/pexels-photo-6585757.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/18285887/pexels-photo-18285887.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8143671/pexels-photo-8143671.jpeg?auto=compress&cs=tinysrgb&h=650&w=940"]'::text,
    true
  ),
  (
    '4 Bedroom Terraced Duplex in Gated Estate',
    120000000,
    'Wuse 2',
    'Terraced Duplex',
    4, 5,
    'Elegant 4 bedroom terraced duplex located in a secure gated estate in Wuse 2, minutes from Aminu Kano Crescent. Features a modern open-plan kitchen, guest toilet, balcony overlooking the estate gardens, and 24-hour security with constant power supply. Ideal for families and executives who want to live in the centre of Abuja.',
    '["https://images.pexels.com/photos/7031594/pexels-photo-7031594.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8089172/pexels-photo-8089172.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8134808/pexels-photo-8134808.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/7166645/pexels-photo-7166645.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/7546323/pexels-photo-7546323.jpeg?auto=compress&cs=tinysrgb&h=650&w=940"]'::text,
    true
  ),
  (
    '3 Bedroom Luxury Flat',
    65000000,
    'Garki',
    'Apartment / Flat',
    3, 4,
    'Newly renovated 3 bedroom flat in a serviced apartment block in Garki, close to the Central Business District. Features a modern kitchen, spacious rooms with fitted wardrobes, standby generator, treated water supply, and secure parking. Perfect for professionals who want to live or invest close to work.',
    '["https://images.pexels.com/photos/7031607/pexels-photo-7031607.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/29012619/pexels-photo-29012619.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8135505/pexels-photo-8135505.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/7045703/pexels-photo-7045703.jpeg?auto=compress&cs=tinysrgb&h=650&w=940"]'::text,
    false
  ),
  (
    '6 Bedroom Mansion with Swimming Pool',
    450000000,
    'Maitama',
    'Mansion',
    6, 8,
    'An exceptional mansion in Maitama, Abuja''s most prestigious district. This architectural masterpiece offers a grand double-volume living area, cinema room, gourmet kitchen, swimming pool with pool house, and beautifully landscaped grounds. Fully automated with smart-home features and dedicated staff quarters. A rare opportunity in Maitama.',
    '["https://images.pexels.com/photos/8143671/pexels-photo-8143671.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8135496/pexels-photo-8135496.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8135118/pexels-photo-8135118.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8142046/pexels-photo-8142046.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8089172/pexels-photo-8089172.jpeg?auto=compress&cs=tinysrgb&h=650&w=940"]'::text,
    true
  ),
  (
    '4 Bedroom Semi-Detached Duplex',
    78000000,
    'Lugbe',
    'Semi-Detached Duplex',
    4, 4,
    'Brand new 4 bedroom semi-detached duplex in a fast-developing estate along the Airport Road, Lugbe. Features spacious rooms, modern kitchen with island, tiled floors throughout, and a fenced compound with gate. Excellent value for first-time home buyers — just minutes from the Nnamdi Azikiwe International Airport.',
    '["https://images.pexels.com/photos/4913326/pexels-photo-4913326.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/7174386/pexels-photo-7174386.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8082562/pexels-photo-8082562.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/7031879/pexels-photo-7031879.jpeg?auto=compress&cs=tinysrgb&h=650&w=940"]'::text,
    false
  ),
  (
    '3 Bedroom Bungalow',
    42000000,
    'Kubwa',
    'Bungalow',
    3, 3,
    'Affordable 3 bedroom bungalow in a peaceful neighbourhood in Kubwa. The home features a large living room, dining area, fitted kitchen, and a big compound that can accommodate several cars. Great option for young families and investors looking for rental income in a high-demand area.',
    '["https://images.pexels.com/photos/7174115/pexels-photo-7174115.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/8082243/pexels-photo-8082243.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/6434592/pexels-photo-6434592.jpeg?auto=compress&cs=tinysrgb&h=650&w=940","https://images.pexels.com/photos/6903160/pexels-photo-6903160.jpeg?auto=compress&cs=tinysrgb&h=650&w=940"]'::text,
    false
  )
) AS v(title, price, area, property_type, bedrooms, bathrooms, description, images, featured)
WHERE NOT EXISTS (
  SELECT 1 FROM public.properties p WHERE p.title = v.title
);
