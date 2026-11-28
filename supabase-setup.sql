-- Run this once in Supabase > SQL Editor > New query > Run.
create table if not exists public.birthday_notes (
  id bigint generated always as identity primary key,
  sender text not null,
  message text,
  image_url text,
  caption text,
  created_at timestamptz default now()
);

alter table public.birthday_notes enable row level security;

drop policy if exists "Public can read birthday notes" on public.birthday_notes;
create policy "Public can read birthday notes"
on public.birthday_notes for select to anon using (true);

drop policy if exists "Public can submit birthday notes" on public.birthday_notes;
create policy "Public can submit birthday notes"
on public.birthday_notes for insert to anon
with check (
  length(sender) <= 80
  and (message is null or length(message) <= 4000)
  and (caption is null or length(caption) <= 250)
);


insert into storage.buckets (id, name, public)
values ('birthday-photos', 'birthday-photos', true)
on conflict (id) do update set public = excluded.public;

drop policy if exists "Public can view birthday photos" on storage.objects;
create policy "Public can view birthday photos"
on storage.objects for select to anon
using (bucket_id = 'birthday-photos');

drop policy if exists "Public can upload birthday photos" on storage.objects;
create policy "Public can upload birthday photos"
on storage.objects for insert to anon
with check (bucket_id = 'birthday-photos');
