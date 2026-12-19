-- Run this entire script in Supabase SQL Editor.
create table if not exists public.materials (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  subject text not null,
  semester text not null,
  unit text not null default 'General',
  kind text not null,
  storage_path text not null unique,
  file_name text not null,
  created_at timestamptz not null default now()
);

alter table public.materials enable row level security;

-- Anyone may read resource metadata; only the named faculty account can change it.
drop policy if exists "Public can read materials" on public.materials;
create policy "Public can read materials" on public.materials
for select to anon, authenticated using (true);

drop policy if exists "Only Hemanth can insert materials" on public.materials;
create policy "Only Hemanth can insert materials" on public.materials
for insert to authenticated
with check ((auth.jwt() ->> 'email') = 'hemanthkumar.s@sitmysore.ac.in');

drop policy if exists "Only Hemanth can update materials" on public.materials;
create policy "Only Hemanth can update materials" on public.materials
for update to authenticated
using ((auth.jwt() ->> 'email') = 'hemanthkumar.s@sitmysore.ac.in')
with check ((auth.jwt() ->> 'email') = 'hemanthkumar.s@sitmysore.ac.in');

drop policy if exists "Only Hemanth can delete materials" on public.materials;
create policy "Only Hemanth can delete materials" on public.materials
for delete to authenticated
using ((auth.jwt() ->> 'email') = 'hemanthkumar.s@sitmysore.ac.in');

-- Public-read bucket: students can download known resource URLs; upload/update/delete remain admin-only.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('study-materials', 'study-materials', true, 26214400,
  array['application/pdf','application/vnd.ms-powerpoint',
  'application/vnd.openxmlformats-officedocument.presentationml.presentation',
  'application/msword','application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'application/vnd.ms-excel','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'])
on conflict (id) do update set public=false, file_size_limit=26214400;

drop policy if exists "Only Hemanth can upload study materials" on storage.objects;
create policy "Only Hemanth can upload study materials"
on storage.objects for insert to authenticated
with check (bucket_id = 'study-materials'
and (auth.jwt() ->> 'email') = 'hemanthkumar.s@sitmysore.ac.in');

drop policy if exists "Only Hemanth can update study materials" on storage.objects;
create policy "Only Hemanth can update study materials"
on storage.objects for update to authenticated
using (bucket_id = 'study-materials'
and (auth.jwt() ->> 'email') = 'hemanthkumar.s@sitmysore.ac.in')
with check (bucket_id = 'study-materials'
and (auth.jwt() ->> 'email') = 'hemanthkumar.s@sitmysore.ac.in');

drop policy if exists "Only Hemanth can delete study materials" on storage.objects;
create policy "Only Hemanth can delete study materials"
on storage.objects for delete to authenticated
using (bucket_id = 'study-materials'
and (auth.jwt() ->> 'email') = 'hemanthkumar.s@sitmysore.ac.in');

-- The bucket is public-read so students can download resources without signing in.
-- Upload, update and delete remain restricted to the authorised faculty above.
