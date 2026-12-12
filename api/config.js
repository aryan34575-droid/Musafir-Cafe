// Vercel serverless endpoint: exposes only Supabase's public browser credentials.
module.exports = function handler(req, res) {
  res.setHeader("Cache-Control", "no-store, max-age=0");
  const url = process.env.SUPABASE_URL || process.env.NEXT_PUBLIC_SUPABASE_URL || "";
  const key = process.env.SUPABASE_ANON_KEY || process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY || process.env.SUPABASE_PUBLISHABLE_KEY || "";
  if (!url || !key) {
    return res.status(503).json({ configured: false });
  }
  return res.status(200).json({ configured: true, SUPABASE_URL: url, SUPABASE_ANON_KEY: key });
};
