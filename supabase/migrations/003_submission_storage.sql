-- Private Storage bucket for files attached to public forms
-- (startup presentations in `applications`, manuscripts in `article_submissions`).
-- Anyone may upload; only authenticated admins may read or delete.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'submissions',
  'submissions',
  false,
  10485760,
  array[
    'application/pdf',
    'application/msword',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'application/vnd.ms-powerpoint',
    'application/vnd.openxmlformats-officedocument.presentationml.presentation'
  ]
)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Public upload submissions" on storage.objects;
create policy "Public upload submissions"
on storage.objects
for insert
with check (
  bucket_id = 'submissions'
  and (storage.foldername(name))[1] in ('applications', 'articles')
);

drop policy if exists "Admin read submissions" on storage.objects;
create policy "Admin read submissions"
on storage.objects
for select
using (bucket_id = 'submissions' and auth.role() = 'authenticated');

drop policy if exists "Admin delete submissions" on storage.objects;
create policy "Admin delete submissions"
on storage.objects
for delete
using (bucket_id = 'submissions' and auth.role() = 'authenticated');
