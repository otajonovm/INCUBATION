import { computed, ref, shallowRef, toValue, watch } from 'vue'
import { useI18n } from 'vue-i18n'
import { useLocalize } from './useLocalize'
import { fetchTags, searchDepartment } from '../services/departmentApi'
import { SEARCH_SYNONYMS, normalizeSearch, searchLocalCatalog } from '../services/localSearch'
import { localCatalog } from '../data/catalogFallback'

export const SEARCH_GROUPS = ['labs', 'ongoing_projects', 'completed_projects', 'professors']

const SUGGESTION_LIMIT = 6

// PostgREST / Postgres codes meaning the search backend is not deployed yet:
// unknown RPC, undefined function, undefined table.
const MISSING_BACKEND_CODES = new Set(['PGRST202', 'PGRST205', '42883', '42P01'])

const emptyResults = () => Object.fromEntries(SEARCH_GROUPS.map((group) => [group, []]))

const toResults = (data) =>
  Object.fromEntries(SEARCH_GROUPS.map((group) => [group, Array.isArray(data?.[group]) ? data[group] : []]))

let tagsPromise = null
const loadTags = () => {
  tagsPromise ??= fetchTags()
    .then((tags) => (tags?.length ? tags : localCatalog.tags()))
    .catch(() => localCatalog.tags())
  return tagsPromise
}

const levenshtein = (a, b) => {
  const previous = Array.from({ length: b.length + 1 }, (_, index) => index)
  for (let i = 1; i <= a.length; i++) {
    let diagonal = previous[0]
    previous[0] = i
    for (let j = 1; j <= b.length; j++) {
      const above = previous[j]
      previous[j] = Math.min(previous[j] + 1, previous[j - 1] + 1, diagonal + (a[i - 1] === b[j - 1] ? 0 : 1))
      diagonal = above
    }
  }
  return previous[b.length]
}

/** 3 = prefix match, 2 = substring, 1 = small typo distance, 0 = unrelated. */
const similarity = (query, words) => {
  const tokens = query.split(' ').filter((token) => token.length >= 2)
  let best = 0
  for (const word of words) {
    for (const token of [query, ...tokens]) {
      if (word.startsWith(token) || token.startsWith(word)) best = Math.max(best, 3)
      else if (word.includes(token) || token.includes(word)) best = Math.max(best, 2)
      else if (token.length >= 4 && levenshtein(token, word) <= Math.max(1, Math.floor(word.length / 4))) best = Math.max(best, 1)
    }
  }
  return best
}

const tagWords = (tag) => {
  const synonyms = SEARCH_SYNONYMS.find((group) => group.tag === tag.slug)?.synonyms ?? []
  const phrases = [tag.slug, ...Object.values(tag.name ?? {}), ...synonyms].map(normalizeSearch).filter(Boolean)
  return [...new Set(phrases.flatMap((phrase) => [phrase, ...phrase.split(' ')]).filter((word) => word.length >= 2))]
}

/** Tags close to the query (prefix, substring or typo distance); the first tags when nothing is close. */
const suggestTags = async (query) => {
  const tags = await loadTags()
  const normalized = normalizeSearch(query)
  const ranked = tags
    .map((tag) => ({ tag, score: similarity(normalized, tagWords(tag)) }))
    .filter((entry) => entry.score > 0)
    .sort((a, b) => b.score - a.score)
    .map((entry) => entry.tag)
  return {
    similar: ranked.length > 0,
    tags: (ranked.length ? ranked : tags).slice(0, SUGGESTION_LIMIT),
  }
}

/**
 * Runs public.search_department whenever the query or open-only flag changes.
 * `query` and `openOnly` may be refs, getters or plain values.
 */
export const useDepartmentSearch = ({ query, openOnly = false }) => {
  const { locale } = useI18n()
  const { tr } = useLocalize()

  const results = shallowRef(emptyResults())
  const meta = shallowRef(null)
  const loading = ref(false)
  const error = shallowRef(null)
  const isFallback = ref(false)
  const suggestionTags = shallowRef([])
  const suggestionsAreSimilar = ref(false)

  const trimmedQuery = computed(() => String(toValue(query) ?? '').trim())
  const total = computed(() => SEARCH_GROUPS.reduce((sum, group) => sum + results.value[group].length, 0))
  const status = computed(() => {
    if (!trimmedQuery.value) return 'idle'
    if (loading.value) return 'loading'
    if (error.value) return 'error'
    return total.value ? 'results' : 'empty'
  })
  const suggestions = computed(() =>
    suggestionTags.value.map((tag) => ({ slug: tag.slug, label: tr(tag.name) })),
  )

  let requestId = 0

  const run = async () => {
    const id = ++requestId
    const q = trimmedQuery.value
    const onlyOpen = Boolean(toValue(openOnly))

    error.value = null
    suggestionTags.value = []
    if (!q) {
      results.value = emptyResults()
      meta.value = null
      loading.value = false
      return
    }

    loading.value = true
    try {
      let data
      let fallback = false
      try {
        data = await searchDepartment(q, locale.value, onlyOpen)
      } catch (rpcError) {
        if (!MISSING_BACKEND_CODES.has(rpcError?.code)) throw rpcError
        data = searchLocalCatalog(q, { openOnly: onlyOpen, lang: locale.value })
        fallback = true
      }
      if (id !== requestId) return

      const next = toResults(data)
      results.value = next
      meta.value = data?.meta ?? null
      isFallback.value = fallback

      if (SEARCH_GROUPS.every((group) => next[group].length === 0)) {
        const suggestion = await suggestTags(q)
        if (id !== requestId) return
        suggestionTags.value = suggestion.tags
        suggestionsAreSimilar.value = suggestion.similar
      }
    } catch (searchError) {
      if (id !== requestId) return
      console.error('[useDepartmentSearch]', searchError)
      error.value = searchError
      results.value = emptyResults()
      meta.value = null
    } finally {
      if (id === requestId) loading.value = false
    }
  }

  watch([trimmedQuery, () => Boolean(toValue(openOnly))], run, { immediate: true })

  return {
    results,
    meta,
    total,
    status,
    loading,
    error,
    isFallback,
    suggestions,
    suggestionsAreSimilar,
    retry: run,
  }
}
