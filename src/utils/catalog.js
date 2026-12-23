/** Unique tag options across the given items, sorted by localized label. */
export const tagOptions = (items, tr) => {
  const labels = new Map()
  items.forEach((item) => (item.tags ?? []).forEach((tag) => labels.set(tag.slug, tr(tag.name))))
  return [...labels]
    .map(([value, label]) => ({ value, label }))
    .sort((a, b) => a.label.localeCompare(b.label))
}

export const hasTag = (item, slug) => !slug || (item.tags ?? []).some((tag) => tag.slug === slug)

export const itemKey = (item) => item?.slug ?? item?.id
