-- Department search: keyword search over labs, projects and professors with synonym expansion.
--
-- Client call:
--   supabase.rpc('search_department', { p_query: 'ai', p_lang: 'uz', p_open_only: false })
--
-- Returns:
--   {
--     "labs": [...], "ongoing_projects": [...], "completed_projects": [...], "professors": [...],
--     "meta": { "query", "lang", "open_only", "terms", "synonym_groups" }
--   }
-- Items keep localized jsonb fields ({uz,ru,en}) and use the same shapes as the catalog API
-- (head / lab / lead references and a `tags` array), plus a relevance `score`.

-- ---------------------------------------------------------------------------
-- Helpers
-- ---------------------------------------------------------------------------

-- Lowercase, drop apostrophe variants (so "sun'iy", "sunʼiy" and "suniy" are equal),
-- turn punctuation into spaces and collapse whitespace.
create or replace function public.search_normalize(value text)
returns text
language sql
immutable
parallel safe
set search_path = ''
as $$
  select btrim(regexp_replace(
    regexp_replace(
      translate(lower(coalesce(value, '')), 'ʻʼ‘’`''´', ''),
      '[-_.,;:!?()/\\"«»\[\]{}+&|]', ' ', 'g'
    ),
    '\s+', ' ', 'g'
  ));
$$;

-- All string values of a jsonb document (every locale, every array item) joined by spaces.
create or replace function public.search_jsonb_text(value jsonb)
returns text
language sql
immutable
parallel safe
set search_path = ''
as $$
  select coalesce(string_agg(item #>> '{}', ' '), '')
  from jsonb_path_query(coalesce(value, 'null'::jsonb), 'strict $.** ? (@.type() == "string")') as item;
$$;

-- Short terms (ai, ml, ии, iot) must match a whole word; longer terms may match inside words.
create or replace function public.search_has_term(doc text, term text)
returns boolean
language sql
immutable
parallel safe
set search_path = ''
as $$
  select case
    when char_length(term) <= 3 then strpos(' ' || doc || ' ', ' ' || term || ' ') > 0
    else strpos(doc, term) > 0
  end;
$$;

-- Relevance: +5 when the item carries a matched tag, +3 per term found in the title, +1 per term found elsewhere.
create or replace function public.search_score(
  name_doc text,
  body_doc text,
  item_tag_ids uuid[],
  terms text[],
  match_tag_ids uuid[]
)
returns integer
language sql
immutable
parallel safe
set search_path = ''
as $$
  select (case when item_tag_ids && match_tag_ids then 5 else 0 end)
    + coalesce((
        select sum(
          case
            when public.search_has_term(name_doc, t) then 3
            when public.search_has_term(body_doc, t) then 1
            else 0
          end
        )
        from unnest(terms) as t
      ), 0)::integer;
$$;

-- ---------------------------------------------------------------------------
-- search_department
-- ---------------------------------------------------------------------------

-- p_open_only keeps labs that are open for partnership, and projects / professors that belong to such labs.
create or replace function public.search_department(
  p_query text,
  p_lang text default 'uz',
  p_open_only boolean default false
)
returns jsonb
language plpgsql
stable
security invoker
set search_path = ''
as $$
declare
  c_limit constant integer := 20;
  c_stopwords constant text[] := array[
    'va', 'and', 'the', 'of', 'for', 'in', 'uchun', 'boyicha', 'и', 'или', 'для', 'по',
    'lab', 'labs', 'laboratory', 'laboratoriya', 'laboratoriyasi', 'лаборатория',
    'loyiha', 'loyihalar', 'project', 'projects', 'проект', 'проекты',
    'professor', 'professors', 'профессор', 'ekspert', 'expert', 'эксперт'
  ];
  v_lang text := case when p_lang in ('uz', 'ru', 'en') then p_lang else 'uz' end;
  v_open_only boolean := coalesce(p_open_only, false);
  v_query text := left(public.search_normalize(p_query), 200);
  v_tokens text[];
  v_groups text[];
  v_tag_ids uuid[];
  v_terms text[];
  v_labs jsonb;
  v_ongoing jsonb;
  v_completed jsonb;
  v_professors jsonb;
begin
  if v_query = '' then
    return jsonb_build_object(
      'labs', '[]'::jsonb,
      'ongoing_projects', '[]'::jsonb,
      'completed_projects', '[]'::jsonb,
      'professors', '[]'::jsonb,
      'meta', jsonb_build_object('query', '', 'lang', v_lang, 'open_only', v_open_only, 'terms', '[]'::jsonb, 'synonym_groups', '[]'::jsonb)
    );
  end if;

  v_tokens := array(select distinct t from unnest(string_to_array(v_query, ' ')) as t where t <> '');

  -- Synonym groups matched by the whole query, one of its words, a phrase inside the query,
  -- or a synonym that starts with what was typed (e.g. "kiber" -> "kiberxavfsizlik").
  select
    coalesce(array_agg(s.canonical order by s.canonical), '{}'),
    coalesce(array_agg(s.tag_id) filter (where s.tag_id is not null), '{}')
  into v_groups, v_tag_ids
  from public.search_synonyms s
  where exists (
    select 1
    from unnest(array[s.canonical] || s.synonyms) as raw(word)
    cross join lateral (select public.search_normalize(raw.word) as w) as n
    where n.w <> ''
      and (
        n.w = v_query
        or n.w = any(v_tokens)
        or (char_length(n.w) >= 4 and strpos(v_query, n.w) > 0)
        or (char_length(v_query) >= 4 and starts_with(n.w, v_query))
      )
  );

  -- Search terms: the query itself, its meaningful words and every synonym of the matched groups.
  select coalesce(array_agg(distinct x.term), '{}')
  into v_terms
  from (
    select v_query as term
    union
    select t from unnest(v_tokens) as t where char_length(t) >= 2 and t <> all (c_stopwords)
    union
    select public.search_normalize(w)
    from public.search_synonyms s
    cross join lateral unnest(array[s.canonical] || s.synonyms) as w
    where s.canonical = any (v_groups)
  ) as x
  where x.term <> '';

  -- Tags matched directly by slug or localized name, in addition to the synonym-group tags.
  select coalesce(array_agg(distinct x.id), '{}')
  into v_tag_ids
  from (
    select unnest(v_tag_ids) as id
    union
    select tg.id
    from public.tags tg
    cross join lateral (select public.search_normalize(tg.slug || ' ' || public.search_jsonb_text(tg.name)) as doc) as d
    where exists (select 1 from unnest(v_terms) as t where char_length(t) >= 3 and public.search_has_term(d.doc, t))
  ) as x;

  -- Labs -------------------------------------------------------------------
  with docs as (
    select
      l.*,
      coalesce(array(select lt.tag_id from public.lab_tags lt where lt.lab_id = l.id), '{}'::uuid[]) as tag_ids,
      public.search_normalize(public.search_jsonb_text(l.name)) as name_doc,
      public.search_normalize(concat_ws(' ',
        l.slug,
        public.search_jsonb_text(l.description),
        public.search_jsonb_text(l.equipment),
        (select string_agg(public.search_jsonb_text(tg.name), ' ')
           from public.lab_tags lt join public.tags tg on tg.id = lt.tag_id
          where lt.lab_id = l.id)
      )) as body_doc
    from public.labs l
    where not v_open_only or l.open_for_partnership
  ),
  ranked as (
    select d.*, public.search_score(d.name_doc, d.body_doc, d.tag_ids, v_terms, v_tag_ids) as score
    from docs d
  ),
  best as (
    select * from ranked where score > 0
    order by score desc, sort_order, name ->> v_lang
    limit c_limit
  )
  select coalesce(jsonb_agg(jsonb_build_object(
      'id', b.id,
      'slug', b.slug,
      'name', b.name,
      'description', b.description,
      'image_url', b.image_url,
      'open_for_partnership', b.open_for_partnership,
      'score', b.score,
      'head', (select jsonb_build_object('id', p.id, 'slug', p.slug, 'full_name', p.full_name)
                 from public.professors p where p.id = b.head_professor_id),
      'tags', (select coalesce(jsonb_agg(jsonb_build_object('id', tg.id, 'slug', tg.slug, 'name', tg.name) order by tg.slug), '[]'::jsonb)
                 from public.lab_tags lt join public.tags tg on tg.id = lt.tag_id
                where lt.lab_id = b.id)
    ) order by b.score desc, b.sort_order, b.name ->> v_lang), '[]'::jsonb)
  into v_labs
  from best b;

  -- Projects (ongoing and completed) ----------------------------------------
  with docs as (
    select
      pr.*,
      coalesce(array(select pt.tag_id from public.project_tags pt where pt.project_id = pr.id), '{}'::uuid[]) as tag_ids,
      public.search_normalize(public.search_jsonb_text(pr.title)) as name_doc,
      public.search_normalize(concat_ws(' ',
        pr.slug,
        public.search_jsonb_text(pr.description),
        public.search_jsonb_text(pr.results),
        (select string_agg(public.search_jsonb_text(tg.name), ' ')
           from public.project_tags pt join public.tags tg on tg.id = pt.tag_id
          where pt.project_id = pr.id)
      )) as body_doc
    from public.projects pr
    where not v_open_only
       or exists (select 1 from public.labs l where l.id = pr.lab_id and l.open_for_partnership)
  ),
  ranked as (
    select d.*, public.search_score(d.name_doc, d.body_doc, d.tag_ids, v_terms, v_tag_ids) as score
    from docs d
  ),
  numbered as (
    select r.*, row_number() over (partition by r.status order by r.score desc, r.year desc nulls last, r.sort_order) as rn
    from ranked r
    where r.score > 0
  ),
  items as (
    select
      n.status,
      n.rn,
      jsonb_build_object(
        'id', n.id,
        'slug', n.slug,
        'title', n.title,
        'description', n.description,
        'status', n.status,
        'kind', n.kind,
        'year', n.year,
        'image_url', n.image_url,
        'score', n.score,
        'lab', (select jsonb_build_object('id', l.id, 'slug', l.slug, 'name', l.name, 'open_for_partnership', l.open_for_partnership)
                  from public.labs l where l.id = n.lab_id),
        'lead', (select jsonb_build_object('id', p.id, 'slug', p.slug, 'full_name', p.full_name)
                   from public.professors p where p.id = n.lead_professor_id),
        'tags', (select coalesce(jsonb_agg(jsonb_build_object('id', tg.id, 'slug', tg.slug, 'name', tg.name) order by tg.slug), '[]'::jsonb)
                   from public.project_tags pt join public.tags tg on tg.id = pt.tag_id
                  where pt.project_id = n.id)
      ) as item
    from numbered n
    where n.rn <= c_limit
  )
  select
    coalesce(jsonb_agg(i.item order by i.rn) filter (where i.status = 'ongoing'), '[]'::jsonb),
    coalesce(jsonb_agg(i.item order by i.rn) filter (where i.status = 'completed'), '[]'::jsonb)
  into v_ongoing, v_completed
  from items i;

  -- Professors -------------------------------------------------------------
  with docs as (
    select
      pf.*,
      coalesce(array(select pt.tag_id from public.professor_tags pt where pt.professor_id = pf.id), '{}'::uuid[]) as tag_ids,
      public.search_normalize(pf.full_name) as name_doc,
      public.search_normalize(concat_ws(' ',
        pf.slug,
        public.search_jsonb_text(pf.research_interests),
        public.search_jsonb_text(pf.bio),
        (select string_agg(public.search_jsonb_text(tg.name), ' ')
           from public.professor_tags pt join public.tags tg on tg.id = pt.tag_id
          where pt.professor_id = pf.id)
      )) as body_doc
    from public.professors pf
    where not v_open_only
       or exists (select 1 from public.labs l where l.id = pf.lab_id and l.open_for_partnership)
  ),
  ranked as (
    select d.*, public.search_score(d.name_doc, d.body_doc, d.tag_ids, v_terms, v_tag_ids) as score
    from docs d
  ),
  best as (
    select * from ranked where score > 0
    order by score desc, sort_order, full_name
    limit c_limit
  )
  select coalesce(jsonb_agg(jsonb_build_object(
      'id', b.id,
      'slug', b.slug,
      'full_name', b.full_name,
      'academic_degree', b.academic_degree,
      'position', b.position,
      'research_interests', b.research_interests,
      'photo_url', b.photo_url,
      'score', b.score,
      'lab', (select jsonb_build_object('id', l.id, 'slug', l.slug, 'name', l.name, 'open_for_partnership', l.open_for_partnership)
                from public.labs l where l.id = b.lab_id),
      'tags', (select coalesce(jsonb_agg(jsonb_build_object('id', tg.id, 'slug', tg.slug, 'name', tg.name) order by tg.slug), '[]'::jsonb)
                 from public.professor_tags pt join public.tags tg on tg.id = pt.tag_id
                where pt.professor_id = b.id)
    ) order by b.score desc, b.sort_order, b.full_name), '[]'::jsonb)
  into v_professors
  from best b;

  return jsonb_build_object(
    'labs', v_labs,
    'ongoing_projects', v_ongoing,
    'completed_projects', v_completed,
    'professors', v_professors,
    'meta', jsonb_build_object(
      'query', v_query,
      'lang', v_lang,
      'open_only', v_open_only,
      'terms', to_jsonb(v_terms),
      'synonym_groups', to_jsonb(v_groups)
    )
  );
end;
$$;

revoke all on function public.search_department(text, text, boolean) from public;
grant execute on function public.search_department(text, text, boolean) to anon, authenticated;
