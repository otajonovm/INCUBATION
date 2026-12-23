create table if not exists public.site_content (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.site_content enable row level security;

drop policy if exists "Allow public read site_content" on public.site_content;
create policy "Allow public read site_content"
on public.site_content
for select
using (true);

drop policy if exists "Allow public write site_content" on public.site_content;
drop policy if exists "Allow public update site_content" on public.site_content;

drop policy if exists "Allow authenticated insert site_content" on public.site_content;
create policy "Allow authenticated insert site_content"
on public.site_content
for insert
with check (auth.role() = 'authenticated');

drop policy if exists "Allow authenticated update site_content" on public.site_content;
create policy "Allow authenticated update site_content"
on public.site_content
for update
using (auth.role() = 'authenticated')
with check (auth.role() = 'authenticated');

drop policy if exists "Allow authenticated delete site_content" on public.site_content;
create policy "Allow authenticated delete site_content"
on public.site_content
for delete
using (auth.role() = 'authenticated');
