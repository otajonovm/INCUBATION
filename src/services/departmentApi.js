import { supabase } from '../supabase'
import {
  isLegacyAreas,
  isLegacyDepartmentInfo,
  isLegacyServices,
  isLegacyStaff,
} from '../data/departmentFallback'

const SUBMISSIONS_BUCKET = 'submissions'
const UUID_PATTERN = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

const TAGS = 'tag:tags(id, slug, name)'
const LAB_REF = 'id, slug, name, open_for_partnership'
const PROFESSOR_REF = 'id, slug, full_name'

const unwrap = async (query) => {
  const { data, error } = await query
  if (error) throw error
  return data
}

const byKey = (query, key) => (UUID_PATTERN.test(key) ? query.eq('id', key) : query.eq('slug', key))

const withTags = (row, linkKey) => {
  if (!row) return row
  const { [linkKey]: links = [], ...rest } = row
  return { ...rest, tags: links.map((link) => link.tag).filter(Boolean) }
}

const normalizeProject = (row) => withTags(row, 'project_tags')
const normalizeProfessor = (row) => withTags(row, 'professor_tags')
const normalizeLab = (row) => {
  const lab = withTags(row, 'lab_tags')
  if (!lab) return lab
  if (lab.professors) lab.professors = lab.professors.map(normalizeProfessor)
  if (lab.projects) lab.projects = lab.projects.map(normalizeProject)
  return lab
}

// ---------------------------------------------------------------------------
// Department pages
// ---------------------------------------------------------------------------

export const fetchDepartmentInfoRaw = () =>
  unwrap(supabase.from('department_info').select('*').eq('id', 1).maybeSingle())

export const fetchStaffRaw = () =>
  unwrap(supabase.from('staff').select('*').order('sort_order'))

export const fetchActivityAreasRaw = () =>
  unwrap(supabase.from('activity_areas').select('*').order('sort_order'))

export const fetchServicesRaw = () =>
  unwrap(supabase.from('services').select('*').order('sort_order'))

// Public pages ignore the earlier demo rows so official department content
// is shown until an administrator saves the updated records.
export const fetchDepartmentInfo = async () => {
  const row = await fetchDepartmentInfoRaw()
  return isLegacyDepartmentInfo(row) ? null : row
}

export const fetchStaff = async () => {
  const rows = await fetchStaffRaw()
  return isLegacyStaff(rows) ? [] : rows
}

export const fetchActivityAreas = async () => {
  const rows = await fetchActivityAreasRaw()
  return isLegacyAreas(rows) ? [] : rows
}

export const fetchServices = async () => {
  const rows = await fetchServicesRaw()
  return isLegacyServices(rows) ? [] : rows
}

// ---------------------------------------------------------------------------
// Catalog
// ---------------------------------------------------------------------------

const LAB_FIELDS = `*, head:professors!labs_head_professor_id_fkey(${PROFESSOR_REF}), lab_tags(${TAGS})`
const PROFESSOR_FIELDS = `*, lab:labs!professors_lab_id_fkey(${LAB_REF}), professor_tags(${TAGS})`
const PROJECT_FIELDS = `*, lab:labs(${LAB_REF}), lead:professors(${PROFESSOR_REF}), project_tags(${TAGS})`

export const fetchTags = () =>
  unwrap(supabase.from('tags').select('id, slug, name').order('slug'))

export const fetchLabs = async (limit) => {
  let query = supabase.from('labs').select(LAB_FIELDS).order('sort_order')
  if (limit) query = query.limit(limit)
  return (await unwrap(query)).map(normalizeLab)
}

export const fetchLab = async (key) => {
  const query = supabase
    .from('labs')
    .select(`${LAB_FIELDS}, professors:professors!professors_lab_id_fkey(${PROFESSOR_FIELDS}), projects(${PROJECT_FIELDS})`)
  return normalizeLab(await unwrap(byKey(query, key).maybeSingle()))
}

export const fetchProfessors = async () =>
  (await unwrap(supabase.from('professors').select(PROFESSOR_FIELDS).order('sort_order'))).map(normalizeProfessor)

export const fetchProfessor = async (key) => {
  const query = supabase.from('professors').select(`${PROFESSOR_FIELDS}, projects(${PROJECT_FIELDS})`)
  const professor = normalizeProfessor(await unwrap(byKey(query, key).maybeSingle()))
  if (professor?.projects) professor.projects = professor.projects.map(normalizeProject)
  return professor
}

export const fetchProjects = async (limit) => {
  let query = supabase
    .from('projects')
    .select(PROJECT_FIELDS)
    .order('year', { ascending: false, nullsFirst: false })
    .order('sort_order')
  if (limit) query = query.limit(limit)
  return (await unwrap(query)).map(normalizeProject)
}

export const fetchProject = async (key) =>
  normalizeProject(await unwrap(byKey(supabase.from('projects').select(PROJECT_FIELDS), key).maybeSingle()))

export const fetchConferences = () =>
  unwrap(supabase.from('conferences').select('*').order('starts_on', { ascending: false }))

export const fetchUpcomingConferences = (limit) => {
  let query = supabase.from('conferences').select('*').eq('status', 'upcoming').order('starts_on')
  if (limit) query = query.limit(limit)
  return unwrap(query)
}

export const fetchPortfolio = () =>
  unwrap(supabase.from('portfolio_items').select('*').order('sort_order'))

// ---------------------------------------------------------------------------
// Search (supabase/migrations/002_search_rpc.sql)
// ---------------------------------------------------------------------------

export const searchDepartment = (query, lang, openOnly = false) =>
  unwrap(supabase.rpc('search_department', { p_query: query, p_lang: lang, p_open_only: openOnly }))

// ---------------------------------------------------------------------------
// Public form submissions (anonymous users have INSERT but no SELECT access,
// so rows must not be requested back after inserting).
// ---------------------------------------------------------------------------

const uploadSubmissionFile = async (folder, file) => {
  const safeName = file.name.replace(/[^\w.-]+/g, '_').slice(-100)
  const path = `${folder}/${crypto.randomUUID()}-${safeName}`
  await unwrap(supabase.storage.from(SUBMISSIONS_BUCKET).upload(path, file, { contentType: file.type, upsert: false }))
  return path
}

export const submitPartnerRequest = ({ target_type = 'general', target_id = null, target_label = '', ...fields }) => {
  const hasTarget = target_type !== 'general' && UUID_PATTERN.test(target_id ?? '')
  const lostTarget = target_type !== 'general' && !hasTarget && target_label
  return unwrap(
    supabase.from('partner_requests').insert({
      ...fields,
      message: lostTarget ? `[${target_type}: ${target_label}]\n${fields.message}` : fields.message,
      target_type: hasTarget ? target_type : 'general',
      target_id: hasTarget ? target_id : null,
    }),
  )
}

export const submitApplication = async (fields, file) => {
  const attachment_url = file ? await uploadSubmissionFile('applications', file) : null
  return unwrap(supabase.from('applications').insert({ ...fields, attachment_url }))
}

export const submitArticle = async (fields, file) => {
  const file_url = file ? await uploadSubmissionFile('articles', file) : null
  return unwrap(supabase.from('article_submissions').insert({ ...fields, file_url }))
}
