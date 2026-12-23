// Browser-side mirror of public.search_department (supabase/migrations/002_search_rpc.sql),
// used while the RPC or catalog tables are not deployed yet. Keep the rules in sync with the SQL.
import { localCatalog } from '../data/catalogFallback'

const RESULT_LIMIT = 20

// Mirrors the search_synonyms rows in supabase/seed_demo.sql.
export const SEARCH_SYNONYMS = [
  {
    canonical: 'ai',
    tag: 'ai',
    synonyms: ['ai', 'si', 'suniy intellekt', 'sunʼiy intellekt', 'ии', 'искусственный интеллект', 'artificial intelligence',
      'ml', 'machine learning', 'mashinali oʻqitish', 'машинное обучение', 'deep learning', 'neyron tarmoq', 'нейросеть'],
  },
  {
    canonical: 'cybersecurity',
    tag: 'cybersecurity',
    synonyms: ['cybersecurity', 'cyber security', 'kiberxavfsizlik', 'kiber xavfsizlik', 'axborot xavfsizligi', 'кибербезопасность',
      'информационная безопасность', 'иб', 'infosec', 'security', 'pentest', 'kriptografiya', 'криптография', 'cryptography'],
  },
  {
    canonical: 'iot',
    tag: 'iot',
    synonyms: ['iot', 'internet of things', 'narsalar interneti', 'buyumlar interneti', 'интернет вещей', 'иот', 'sensor',
      'sensorlar', 'датчики', 'smart home', 'aqlli uy', 'умный дом', 'lorawan', 'arduino', 'esp32'],
  },
  {
    canonical: 'data-science',
    tag: 'data-science',
    synonyms: ['data science', 'datascience', 'data analytics', 'maʼlumotlar tahlili', 'наука о данных', 'анализ данных',
      'big data', 'katta maʼlumotlar', 'большие данные', 'analytics', 'analitika', 'аналитика'],
  },
  {
    canonical: 'telecom',
    tag: 'telecom',
    synonyms: ['telecom', 'telecommunications', 'telekommunikatsiya', 'telekommunikatsiyalar', 'telekom', 'aloqa',
      'телекоммуникации', 'телеком', 'связь', 'networking', 'tarmoq', 'tarmoqlar', 'сети', '5g', 'lte', 'lorawan'],
  },
]

const STOPWORDS = new Set([
  'va', 'and', 'the', 'of', 'for', 'in', 'uchun', 'boyicha', 'и', 'или', 'для', 'по',
  'lab', 'labs', 'laboratory', 'laboratoriya', 'laboratoriyasi', 'лаборатория',
  'loyiha', 'loyihalar', 'project', 'projects', 'проект', 'проекты',
  'professor', 'professors', 'профессор', 'ekspert', 'expert', 'эксперт',
])

export const normalizeSearch = (value) =>
  String(value ?? '')
    .toLowerCase()
    .replace(/[ʻʼ‘’`'´]/g, '')
    .replace(/[-_.,;:!?()/\\"«»[\]{}+&|]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()

/** Every string inside a localized value / list / object, joined by spaces. */
const textOf = (value) => {
  if (value == null) return ''
  if (typeof value === 'object') return Object.values(value).map(textOf).join(' ')
  return String(value)
}

const hasTerm = (doc, term) => (term.length <= 3 ? ` ${doc} `.includes(` ${term} `) : doc.includes(term))

const synonymWords = (group) => [group.canonical, ...group.synonyms].map(normalizeSearch).filter(Boolean)

export const expandQuery = (rawQuery) => {
  const query = normalizeSearch(rawQuery).slice(0, 200)
  if (!query) return { query, terms: [], groups: [], tagSlugs: [] }

  const tokens = [...new Set(query.split(' '))]
  const groups = SEARCH_SYNONYMS.filter((group) =>
    synonymWords(group).some(
      (word) =>
        word === query ||
        tokens.includes(word) ||
        (word.length >= 4 && query.includes(word)) ||
        (query.length >= 4 && word.startsWith(query)),
    ),
  )

  const terms = [
    ...new Set([
      query,
      ...tokens.filter((token) => token.length >= 2 && !STOPWORDS.has(token)),
      ...groups.flatMap(synonymWords),
    ]),
  ]

  const tagSlugs = new Set(groups.map((group) => group.tag))
  localCatalog.tags().forEach((tag) => {
    const doc = normalizeSearch(`${tag.slug} ${textOf(tag.name)}`)
    if (terms.some((term) => term.length >= 3 && hasTerm(doc, term))) tagSlugs.add(tag.slug)
  })

  return { query, terms, groups: groups.map((group) => group.canonical).sort(), tagSlugs: [...tagSlugs] }
}

const score = (nameDoc, bodyDoc, itemTags, { terms, tagSlugs }) =>
  (itemTags.some((tag) => tagSlugs.includes(tag.slug)) ? 5 : 0) +
  terms.reduce((sum, term) => sum + (hasTerm(nameDoc, term) ? 3 : hasTerm(bodyDoc, term) ? 1 : 0), 0)

const rank = (items, toDocs, expansion) =>
  items
    .map((item) => {
      const [nameDoc, bodyDoc] = toDocs(item).map(normalizeSearch)
      return { ...item, score: score(nameDoc, bodyDoc, item.tags ?? [], expansion) }
    })
    .filter((item) => item.score > 0)
    .sort((a, b) => b.score - a.score)
    .slice(0, RESULT_LIMIT)

const tagText = (item) => (item.tags ?? []).map((tag) => textOf(tag.name)).join(' ')

export const searchLocalCatalog = (rawQuery, { openOnly = false, lang = 'uz' } = {}) => {
  const expansion = expandQuery(rawQuery)
  const meta = { query: expansion.query, lang, open_only: openOnly, terms: expansion.terms, synonym_groups: expansion.groups }
  if (!expansion.query) return { labs: [], ongoing_projects: [], completed_projects: [], professors: [], meta }

  const labOpen = (item) => !openOnly || Boolean(item.lab?.open_for_partnership)

  const labs = rank(
    localCatalog.labs().filter((lab) => !openOnly || lab.open_for_partnership),
    (lab) => [textOf(lab.name), [lab.slug, textOf(lab.description), textOf(lab.equipment), tagText(lab)].join(' ')],
    expansion,
  )
  const projects = (status) =>
    rank(
      localCatalog.projects().filter((project) => project.status === status && labOpen(project)),
      (project) => [textOf(project.title), [project.slug, textOf(project.description), textOf(project.results), tagText(project)].join(' ')],
      expansion,
    )
  const professors = rank(
    localCatalog.professors().filter(labOpen),
    (professor) => [professor.full_name, [professor.slug, textOf(professor.research_interests), textOf(professor.bio), tagText(professor)].join(' ')],
    expansion,
  )

  return {
    labs,
    ongoing_projects: projects('ongoing'),
    completed_projects: projects('completed'),
    professors,
    meta,
  }
}
