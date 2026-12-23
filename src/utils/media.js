export const PLACEHOLDER_IMAGE = '/placeholder.svg'

const STORAGE_BUCKET = 'site-media'

export const storageImageUrl = (path) => {
  if (!path) return PLACEHOLDER_IMAGE
  if (/^(https?:|data:|\/)/.test(path)) return path

  const baseUrl = import.meta.env.VITE_SUPABASE_URL
  if (!baseUrl) return PLACEHOLDER_IMAGE
  return `${baseUrl.replace(/\/$/, '')}/storage/v1/object/public/${STORAGE_BUCKET}/${path}`
}

export const handleImageError = (event) => {
  if (!event.target.src.endsWith(PLACEHOLDER_IMAGE)) {
    event.target.src = PLACEHOLDER_IMAGE
  }
}
