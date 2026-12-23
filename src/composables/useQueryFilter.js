import { computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'

/**
 * Returns `update(patch)`, which merges the patch into the current query in a single navigation.
 * Empty values remove the parameter. Use it whenever several filters change at once, because
 * consecutive `router.replace` calls would each start from the not-yet-updated query.
 */
export const useQueryUpdate = () => {
  const route = useRoute()
  const router = useRouter()

  return (patch) => {
    const query = { ...route.query }
    Object.entries(patch).forEach(([name, value]) => {
      if (value) query[name] = value
      else delete query[name]
    })
    router.replace({ query })
  }
}

/** Two-way binding between a filter value and a URL query parameter. */
export const useQueryFilter = (name, defaultValue = '') => {
  const route = useRoute()
  const update = useQueryUpdate()

  return computed({
    get: () => {
      const value = route.query[name]
      return typeof value === 'string' && value ? value : defaultValue
    },
    set: (value) => update({ [name]: value === defaultValue ? '' : value }),
  })
}
