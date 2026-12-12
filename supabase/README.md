# Musafir Cafe ordering setup

1. In the linked Supabase project, run the base schema documented at the end of `index.html` if it has not already been run.
2. Run `supabase/migrations/20261212_musafir_qr_order_tracking.sql` in the Supabase SQL Editor.
3. In Vercel → Project → Settings → Environment Variables, set these for Production and Preview:
   - `SUPABASE_URL`: Supabase Project URL
   - `SUPABASE_ANON_KEY`: Supabase publishable/anon key (never the service-role key)
4. Redeploy the Vercel project.
5. Create one QR code per table using the production URL with a table query, for example `https://musafir-cafe-rho.vercel.app/?table=T01`, `?table=T02`, etc.
6. Staff update `public.orders.status` in the Supabase dashboard to `confirmed`, `preparing`, `ready`, or `completed`. Guest tracking polls the secure `track_musafir_order` RPC every 12 seconds.

The browser only receives the Supabase URL and public anon/publishable key. Never expose `SUPABASE_SERVICE_ROLE_KEY`.
