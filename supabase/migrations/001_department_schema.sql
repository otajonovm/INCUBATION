-- Relational schema for the department site.
-- Localized text columns are jsonb objects: { "uz": "...", "ru": "...", "en": "..." }.
-- Localized lists (equipment, interests, results) are jsonb objects of arrays: { "uz": [...], "ru": [...], "en": [...] }.
-- Image columns (*_url) hold either an absolute URL or an object path inside the public `site-media` Storage bucket.

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------------------
-- Enums
-- ---------------------------------------------------------------------------

do $$
begin
  create type public.project_status as enum ('ongoing', 'completed');
exception when duplicate_object then null;
end $$;

do $$
begin
  create type public.project_kind as enum ('research', 'startup', 'commercialization');
exception when duplicate_object then null;
end $$;

do $$
begin
  create type public.conference_status as enum ('upcoming', 'past');
exception when duplicate_object then null;
end $$;

do $$
begin
  create type public.request_target_type as enum ('lab', 'project', 'professor', 'general');
exception when duplicate_object then null;
end $$;

do $$
begin
  create type public.submission_status as enum ('new', 'in_review', 'accepted', 'rejected');
exception when duplicate_object then null;
end $$;

-- ---------------------------------------------------------------------------
-- Helpers
-- ---------------------------------------------------------------------------

create or replace function public.is_localized_text(value jsonb)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select case
    when jsonb_typeof(value) <> 'object' then false
    else value ? 'uz'
      and coalesce((select bool_and(jsonb_typeof(v) = 'string') from jsonb_each(value) as e(k, v)), false)
  end;
$$;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ---------------------------------------------------------------------------
-- Public content tables
-- ---------------------------------------------------------------------------

create table if not exists public.department_info (
  id smallint primary key default 1 check (id = 1),
  name jsonb not null check (public.is_localized_text(name)),
  about jsonb not null default '{"uz": ""}' check (public.is_localized_text(about)),
  mission jsonb not null default '{"uz": ""}' check (public.is_localized_text(mission)),
  vision jsonb not null default '{"uz": ""}' check (public.is_localized_text(vision)),
  -- [{ "full_name": "...", "position": {uz,ru,en}, "photo_url": "...", "phone": "...", "email": "...", "reception_hours": {uz,ru,en} }]
  leadership jsonb not null default '[]' check (jsonb_typeof(leadership) = 'array'),
  -- { "phone": "...", "email": "...", "address": {uz,ru,en}, "working_hours": {uz,ru,en}, "map_url": "...", "socials": { "telegram": "..." } }
  contacts jsonb not null default '{}' check (jsonb_typeof(contacts) = 'object'),
  updated_at timestamptz not null default now()
);

create table if not exists public.staff (
  id uuid primary key default gen_random_uuid(),
  unit jsonb not null check (public.is_localized_text(unit)),
  position jsonb not null check (public.is_localized_text(position)),
  full_name text not null,
  photo_url text,
  phone text,
  email text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.activity_areas (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title jsonb not null check (public.is_localized_text(title)),
  description jsonb not null default '{"uz": ""}' check (public.is_localized_text(description)),
  icon text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.services (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title jsonb not null check (public.is_localized_text(title)),
  description jsonb not null default '{"uz": ""}' check (public.is_localized_text(description)),
  icon text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.labs (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name jsonb not null check (public.is_localized_text(name)),
  description jsonb not null default '{"uz": ""}' check (public.is_localized_text(description)),
  head_professor_id uuid,
  equipment jsonb not null default '{"uz": []}' check (jsonb_typeof(equipment) = 'object'),
  open_for_partnership boolean not null default false,
  image_url text,
  contact_email text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.professors (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  full_name text not null,
  academic_degree jsonb not null default '{"uz": ""}' check (public.is_localized_text(academic_degree)),
  position jsonb not null default '{"uz": ""}' check (public.is_localized_text(position)),
  research_interests jsonb not null default '{"uz": []}' check (jsonb_typeof(research_interests) = 'object'),
  bio jsonb not null default '{"uz": ""}' check (public.is_localized_text(bio)),
  lab_id uuid references public.labs(id) on delete set null,
  email text,
  phone text,
  photo_url text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

do $$
begin
  alter table public.labs
    add constraint labs_head_professor_id_fkey
    foreign key (head_professor_id) references public.professors(id) on delete set null;
exception when duplicate_object then null;
end $$;

create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title jsonb not null check (public.is_localized_text(title)),
  description jsonb not null default '{"uz": ""}' check (public.is_localized_text(description)),
  status public.project_status not null default 'ongoing',
  kind public.project_kind not null default 'research',
  year smallint check (year between 1990 and 2100),
  results jsonb not null default '{"uz": []}' check (jsonb_typeof(results) = 'object'),
  lab_id uuid references public.labs(id) on delete set null,
  lead_professor_id uuid references public.professors(id) on delete set null,
  image_url text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.conferences (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title jsonb not null check (public.is_localized_text(title)),
  starts_on date not null,
  ends_on date,
  location jsonb not null default '{"uz": ""}' check (public.is_localized_text(location)),
  description jsonb not null default '{"uz": ""}' check (public.is_localized_text(description)),
  registration_url text,
  status public.conference_status not null default 'upcoming',
  image_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (ends_on is null or ends_on >= starts_on)
);

create table if not exists public.portfolio_items (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title jsonb not null check (public.is_localized_text(title)),
  client text,
  problem jsonb not null default '{"uz": ""}' check (public.is_localized_text(problem)),
  solution jsonb not null default '{"uz": ""}' check (public.is_localized_text(solution)),
  result jsonb not null default '{"uz": ""}' check (public.is_localized_text(result)),
  year smallint check (year between 1990 and 2100),
  image_url text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.tags (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name jsonb not null check (public.is_localized_text(name)),
  created_at timestamptz not null default now()
);

create table if not exists public.lab_tags (
  lab_id uuid not null references public.labs(id) on delete cascade,
  tag_id uuid not null references public.tags(id) on delete cascade,
  primary key (lab_id, tag_id)
);

create table if not exists public.project_tags (
  project_id uuid not null references public.projects(id) on delete cascade,
  tag_id uuid not null references public.tags(id) on delete cascade,
  primary key (project_id, tag_id)
);

create table if not exists public.professor_tags (
  professor_id uuid not null references public.professors(id) on delete cascade,
  tag_id uuid not null references public.tags(id) on delete cascade,
  primary key (professor_id, tag_id)
);

create table if not exists public.search_synonyms (
  id uuid primary key default gen_random_uuid(),
  canonical text not null unique check (canonical = lower(canonical)),
  synonyms text[] not null default '{}',
  tag_id uuid references public.tags(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- Form submission tables
-- ---------------------------------------------------------------------------

create table if not exists public.partner_requests (
  id uuid primary key default gen_random_uuid(),
  full_name text not null check (char_length(full_name) between 2 and 200),
  organization text check (char_length(organization) <= 300),
  phone text check (char_length(phone) <= 50),
  email text check (char_length(email) <= 320),
  message text not null check (char_length(message) between 1 and 5000),
  target_type public.request_target_type not null default 'general',
  target_id uuid,
  status public.submission_status not null default 'new',
  admin_note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (phone is not null or email is not null),
  check ((target_type = 'general') = (target_id is null))
);

create table if not exists public.applications (
  id uuid primary key default gen_random_uuid(),
  full_name text not null check (char_length(full_name) between 2 and 200),
  organization text check (char_length(organization) <= 300),
  phone text check (char_length(phone) <= 50),
  email text check (char_length(email) <= 320),
  project_title text not null check (char_length(project_title) between 2 and 300),
  project_kind public.project_kind,
  project_description text check (char_length(project_description) <= 10000),
  attachment_url text,
  status public.submission_status not null default 'new',
  admin_note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (phone is not null or email is not null)
);

create table if not exists public.article_submissions (
  id uuid primary key default gen_random_uuid(),
  full_name text not null check (char_length(full_name) between 2 and 200),
  organization text check (char_length(organization) <= 300),
  phone text check (char_length(phone) <= 50),
  email text not null check (char_length(email) <= 320),
  journal text,
  article_title text not null check (char_length(article_title) between 2 and 500),
  abstract text check (char_length(abstract) <= 10000),
  keywords text[] not null default '{}',
  file_url text,
  status public.submission_status not null default 'new',
  admin_note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- Indexes
-- ---------------------------------------------------------------------------

create index if not exists staff_sort_order_idx on public.staff (sort_order);
create index if not exists professors_lab_id_idx on public.professors (lab_id);
create index if not exists labs_head_professor_id_idx on public.labs (head_professor_id);
create index if not exists projects_lab_id_idx on public.projects (lab_id);
create index if not exists projects_lead_professor_id_idx on public.projects (lead_professor_id);
create index if not exists projects_status_kind_idx on public.projects (status, kind);
create index if not exists conferences_status_starts_on_idx on public.conferences (status, starts_on desc);
create index if not exists lab_tags_tag_id_idx on public.lab_tags (tag_id);
create index if not exists project_tags_tag_id_idx on public.project_tags (tag_id);
create index if not exists professor_tags_tag_id_idx on public.professor_tags (tag_id);
create index if not exists search_synonyms_synonyms_idx on public.search_synonyms using gin (synonyms);
create index if not exists partner_requests_status_idx on public.partner_requests (status, created_at desc);
create index if not exists applications_status_idx on public.applications (status, created_at desc);
create index if not exists article_submissions_status_idx on public.article_submissions (status, created_at desc);

-- ---------------------------------------------------------------------------
-- updated_at triggers
-- ---------------------------------------------------------------------------

do $$
declare
  t text;
begin
  foreach t in array array[
    'department_info', 'staff', 'activity_areas', 'services', 'labs', 'professors',
    'projects', 'conferences', 'portfolio_items', 'search_synonyms',
    'partner_requests', 'applications', 'article_submissions'
  ]
  loop
    execute format('drop trigger if exists set_updated_at on public.%I', t);
    execute format(
      'create trigger set_updated_at before update on public.%I for each row execute function public.set_updated_at()',
      t
    );
  end loop;
end $$;

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------

-- Public content: anyone reads, only authenticated admins write.
do $$
declare
  t text;
begin
  foreach t in array array[
    'department_info', 'staff', 'activity_areas', 'services', 'labs', 'professors',
    'projects', 'conferences', 'portfolio_items', 'tags',
    'lab_tags', 'project_tags', 'professor_tags', 'search_synonyms'
  ]
  loop
    execute format('alter table public.%I enable row level security', t);

    execute format('drop policy if exists "Public read" on public.%I', t);
    execute format('create policy "Public read" on public.%I for select using (true)', t);

    execute format('drop policy if exists "Admin insert" on public.%I', t);
    execute format(
      'create policy "Admin insert" on public.%I for insert with check (auth.role() = ''authenticated'')',
      t
    );

    execute format('drop policy if exists "Admin update" on public.%I', t);
    execute format(
      'create policy "Admin update" on public.%I for update using (auth.role() = ''authenticated'') with check (auth.role() = ''authenticated'')',
      t
    );

    execute format('drop policy if exists "Admin delete" on public.%I', t);
    execute format(
      'create policy "Admin delete" on public.%I for delete using (auth.role() = ''authenticated'')',
      t
    );
  end loop;
end $$;

-- Form submissions: anyone submits (only as a fresh request), only authenticated admins read and process.
-- Clients must insert without requesting the row back (no `.select()` after `.insert()`),
-- because anonymous users have no SELECT access.
do $$
declare
  t text;
begin
  foreach t in array array['partner_requests', 'applications', 'article_submissions']
  loop
    execute format('alter table public.%I enable row level security', t);

    execute format('drop policy if exists "Public insert" on public.%I', t);
    execute format(
      'create policy "Public insert" on public.%I for insert with check (status = ''new'' and admin_note is null)',
      t
    );

    execute format('drop policy if exists "Admin read" on public.%I', t);
    execute format(
      'create policy "Admin read" on public.%I for select using (auth.role() = ''authenticated'')',
      t
    );

    execute format('drop policy if exists "Admin update" on public.%I', t);
    execute format(
      'create policy "Admin update" on public.%I for update using (auth.role() = ''authenticated'') with check (auth.role() = ''authenticated'')',
      t
    );

    execute format('drop policy if exists "Admin delete" on public.%I', t);
    execute format(
      'create policy "Admin delete" on public.%I for delete using (auth.role() = ''authenticated'')',
      t
    );
  end loop;
end $$;
