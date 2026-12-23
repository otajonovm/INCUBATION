import { onMounted, ref, shallowRef } from 'vue'

const hasContent = (value) => (Array.isArray(value) ? value.length > 0 : value != null)

export const useRemoteData = (loader, fallback) => {
  const data = shallowRef(fallback)
  const loading = ref(true)
  const isFallback = ref(true)

  onMounted(async () => {
    try {
      const result = await loader()
      if (hasContent(result)) {
        data.value = result
        isFallback.value = false
      }
    } catch (error) {
      console.warn('[useRemoteData] Falling back to local data:', error?.message ?? error)
    } finally {
      loading.value = false
    }
  })

  return { data, loading, isFallback }
}
