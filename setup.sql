-- Quiet hours: database and storage setup for Supabase.
-- Run once in the SQL Editor (Dashboard > SQL Editor > New query > paste > Run).
-- Safe to run again: it replaces its own policies.
--
-- Rules this creates:
--   * Everyone can read photos (the gallery is public).
--   * Only the shared uploader account (uploader@example.com) can add or delete.
--   * Photo files live in a public bucket named "photos", JPEG only, 10 MB each.

create table if not exists public.photos (
  id         uuid primary key default gen_random_uuid(),
  title      text not null default 'Untitled' check (char_length(title) <= 80),
  place      text not null default ''         check (char_length(place) <= 80),
  tags       text[] not null default '{}'     check (cardinality(tags) <= 5),
  w          integer not null check (w between 1 and 20000),
  h          integer not null check (h between 1 and 20000),
  created_at timestamptz not null default now()
);

create index if not exists photos_created_at_idx on public.photos (created_at desc);

alter table public.photos enable row level security;

drop policy if exists "photos are public"      on public.photos;
drop policy if exists "uploader can add"       on public.photos;
drop policy if exists "uploader can delete"    on public.photos;

create policy "photos are public" on public.photos
  for select to anon, authenticated using (true);

create policy "uploader can add" on public.photos
  for insert to authenticated
  with check ((auth.jwt() ->> 'email') = 'uploader@example.com');

create policy "uploader can delete" on public.photos
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'uploader@example.com');

-- Storage bucket for the image files.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('photos', 'photos', true, 10485760, array['image/jpeg'])
on conflict (id) do update
  set public = true,
      file_size_limit = 10485760,
      allowed_mime_types = array['image/jpeg'];

drop policy if exists "uploader can upload files" on storage.objects;
drop policy if exists "uploader can delete files" on storage.objects;

create policy "uploader can upload files" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'photos' and (auth.jwt() ->> 'email') = 'uploader@example.com');

create policy "uploader can delete files" on storage.objects
  for delete to authenticated
  using (bucket_id = 'photos' and (auth.jwt() ->> 'email') = 'uploader@example.com');
