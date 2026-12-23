export const MAX_UPLOAD_BYTES = 10 * 1024 * 1024
export const DOCUMENT_EXTENSIONS = ['pdf', 'doc', 'docx']
export const PRESENTATION_EXTENSIONS = ['pdf', 'ppt', 'pptx']

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/

export const isValidEmail = (value) => EMAIL_PATTERN.test(value)

/** Returns an i18n key under `forms.` describing the problem, or null when the file is acceptable. */
export const validateFile = (file, extensions) => {
  if (!file) return null
  if (file.size > MAX_UPLOAD_BYTES) return 'fileTooLarge'
  const extension = file.name.split('.').pop()?.toLowerCase()
  return extensions.includes(extension) ? null : 'fileType'
}

/** Trims every string field and turns empty strings into null. */
export const cleanPayload = (fields) =>
  Object.fromEntries(
    Object.entries(fields).map(([key, value]) => [key, typeof value === 'string' ? value.trim() || null : value]),
  )
