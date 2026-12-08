# Abuja Luxury Properties

A complete real estate website for **Abuja Luxury Properties** — Majila Plaza, Gwarinpa, Abuja.
Phone / WhatsApp: **0818 043 7605**

Built with Next.js, Tailwind CSS and Supabase (database + image storage).

## Pages

| Page | Description |
|---|---|
| `/` | Homepage — hero with "Find Your Dream Home in Abuja", search by Area / Type / Price, featured listings, trust badges |
| `/properties` | All listings with filters (area, type, price) |
| `/properties/[id]` | Property details — photo gallery, description, map, WhatsApp enquiry |
| `/about` | About the company — Verified, Free Inspection, No Scam |
| `/contact` | WhatsApp, Call, Office address + map |
| `/admin` | Agent login |
| `/admin/dashboard` | Manage properties |

A floating WhatsApp button is visible on every public page.

## Admin Dashboard

Log in at **/admin**:

- Email: `admin@abujaluxuryproperties.com`
- Password: `admin123`

From the dashboard the agent can:

- Add a new property (title, price in Naira, area, bedrooms, bathrooms, description, photos)
- Edit any property, including changing the price
- Upload new pictures and delete old ones (first picture = cover photo)
- Mark a property as **Sold** or **Available**
- Delete a property

Every change updates the public website immediately because both the site and
the dashboard read from the same Supabase database.

## Deploying on Vercel

1. Push this project to a GitHub repository.
2. On [vercel.com](https://vercel.com), import the repository.
3. Add the two environment variables under **Settings → Environment Variables**:

   ```
   NEXT_PUBLIC_SUPABASE_URL=https://nxnnxrsytycohezozfgg.supabase.co
   NEXT_PUBLIC_SUPABASE_ANON_KEY=<your anon key from .env>
   ```

   (Copy the exact values from the included `.env` file.)
4. Click **Deploy**. No other configuration is needed.

## Local Development

```bash
npm install
npm run dev
```
