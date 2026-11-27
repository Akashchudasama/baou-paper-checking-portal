BAOU Examination – Paper Checking Portal (Supabase Ready)
=========================================================

Files included in this ZIP:
1. index.html   - Updated portal connected to Supabase JS v2 (with LocalStorage cache fallback).
2. supabase.sql - SQL script to create all required tables, indexes, and RLS policies.

Quick Setup Steps:
1. Open your Supabase Dashboard -> SQL Editor -> New Query.
2. Copy and paste the contents of `supabase.sql` and click **Run**.
3. Go to Project Settings -> API in Supabase and copy:
   - Project URL (e.g., https://xyzcompany.supabase.co)
   - anon / public API Key
4. Open `index.html` in a text/code editor and replace lines 70-71:
   const SUPABASE_URL = 'https://YOUR_PROJECT_ID.supabase.co';
   const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
5. Deploy `index.html` to Vercel, GitHub Pages, or open directly in your browser.
