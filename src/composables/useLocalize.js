import { useI18n } from 'vue-i18n'

const pick = (value, locale) => {
  if (value == null || typeof value !== 'object' || Array.isArray(value)) return value
  return value[locale] ?? value.uz ?? Object.values(value)[0]
}

export const useLocalize = () => {
  const { locale } = useI18n()

  const tr = (value) => pick(value, locale.value) ?? ''
  const trList = (value) => {
    const list = pick(value, locale.value)
    return Array.isArray(list) ? list : []
  }

  return { tr, trList }
}
