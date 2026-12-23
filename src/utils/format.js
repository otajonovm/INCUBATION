const DATE_LOCALES = { uz: 'uz-UZ', ru: 'ru-RU', en: 'en-GB' }

const toDate = (value) => new Date(`${value}T00:00:00`)
const intlLocale = (locale) => DATE_LOCALES[locale] ?? 'en-GB'

export const formatDay = (value) => toDate(value).getDate()

export const formatMonthYear = (value, locale) =>
  new Intl.DateTimeFormat(intlLocale(locale), { month: 'short', year: 'numeric' }).format(toDate(value))

export const formatDateRange = (start, end, locale) => {
  const format = new Intl.DateTimeFormat(intlLocale(locale), { day: 'numeric', month: 'long', year: 'numeric' })
  if (!end || end === start) return format.format(toDate(start))
  return format.formatRange(toDate(start), toDate(end))
}
