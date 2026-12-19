# Hemanth Kumar S – EEE Academic Portal

This is a starter project for a public, read-only student resource portal with a faculty-only upload area.

## Important status
The site is **not live yet**. It becomes functional only after you create/configure your own Supabase project and deploy the folder. Do not share passwords, secret keys, or the Supabase service-role key with anyone.

## 1. Create Supabase
1. Sign up at https://supabase.com using an account you control.
2. Create a project (choose a strong database password and keep it private).
3. In Project Settings → API, copy the Project URL and the publishable/anon key.
4. Open `index.html` and replace:
   - `PASTE_YOUR_SUPABASE_PROJECT_URL`
   - `PASTE_YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY`
5. In Authentication → URL Configuration, add your eventual Vercel website URL to the Site URL and Redirect URLs. For initial testing you can use localhost or the deployed URL.

## 2. Configure database and storage
1. Open Supabase → SQL Editor.
2. Paste and run the complete contents of `schema.sql`.
3. Authentication → Providers: ensure Email is enabled.
4. Add `hemanthkumar.s@sitmysore.ac.in` as the only authorised admin in the SQL policy below (already configured).
5. Create/confirm the public website's redirect URL in Supabase Auth settings.

## 3. Deploy for a free address
1. Create an account at https://vercel.com.
2. Deploy this folder using Vercel's project import or Vercel CLI. A generated `*.vercel.app` address is assigned if available.
3. Add that exact deployed URL to Supabase Authentication URL Configuration.
4. Test the email sign-in link, upload a small PDF, and open it in a private/incognito browser window.
5. Share the public URL with students only after testing.

Vercel's Hobby plan is free but is intended for personal, non-commercial use; check its current terms for your intended institutional teaching use before relying on it. Supabase Free currently includes 1 GB file storage and 500 MB database; free projects may pause after a week of inactivity. Check current limits before uploading a large collection.

## 4. How it works
- Students can browse published materials without signing in.
- Only the configured faculty email can request an email sign-in link and upload.
- Resource files are publicly downloadable by design; only the authorised faculty can upload, update or delete them. Do not upload confidential or student-personal information.
- Storage and database policies enforce the admin restriction server-side.

## File size
The starter interface limits uploads to 25 MB per file. Check your Supabase plan and institutional policies before uploading large files or student data.
