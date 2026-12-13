-- Run this entire script in Supabase Dashboard > SQL Editor.
create table if not exists public.family_state (
  id text primary key check (id = 'main'),
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.family_state enable row level security;

drop policy if exists "Anyone can read family state" on public.family_state;
create policy "Anyone can read family state"
  on public.family_state for select
  to anon, authenticated
  using (true);

drop policy if exists "Authenticated admins can insert family state" on public.family_state;
create policy "Authenticated admins can insert family state"
  on public.family_state for insert
  to authenticated
  with check (id = 'main');

drop policy if exists "Authenticated admins can update family state" on public.family_state;
create policy "Authenticated admins can update family state"
  on public.family_state for update
  to authenticated
  using (id = 'main')
  with check (id = 'main');

-- Publicly readable photos/logos; only signed-in admins can upload, replace, or delete.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('family-assets', 'family-assets', true, 52428800,
        array['image/jpeg','image/png','image/webp','image/gif','image/avif','image/heic'])
on conflict (id) do update set public = true, file_size_limit = 52428800;

drop policy if exists "Public can view family assets" on storage.objects;
create policy "Public can view family assets"
  on storage.objects for select
  to public
  using (bucket_id = 'family-assets');

drop policy if exists "Admins can upload family assets" on storage.objects;
create policy "Admins can upload family assets"
  on storage.objects for insert
  to authenticated
  with check (bucket_id = 'family-assets');

drop policy if exists "Admins can update family assets" on storage.objects;
create policy "Admins can update family assets"
  on storage.objects for update
  to authenticated
  using (bucket_id = 'family-assets')
  with check (bucket_id = 'family-assets');

drop policy if exists "Admins can delete family assets" on storage.objects;
create policy "Admins can delete family assets"
  on storage.objects for delete
  to authenticated
  using (bucket_id = 'family-assets');

-- Allow audio uploads for the three logo information pages.
update storage.buckets
set allowed_mime_types = array['image/jpeg','image/png','image/webp','image/gif','image/avif','image/heic','audio/mpeg','audio/mp3','audio/mp4','audio/aac','audio/wav','audio/ogg','audio/webm','audio/x-m4a']
where id = 'family-assets';
