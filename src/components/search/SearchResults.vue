<script setup>
import { computed, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import SearchResultCard from './SearchResultCard.vue'
import PartnerRequestModal from '../forms/PartnerRequestModal.vue'

const props = defineProps({
  /** { labs, ongoing_projects, completed_projects, professors } */
  results: { type: Object, required: true },
  /** '' (all) | 'lab' | 'project' | 'professor' */
  type: { type: String, default: '' },
  openOnly: { type: Boolean, default: false },
})

const { t } = useI18n()

const SECTIONS = [
  { key: 'labs', type: 'lab' },
  { key: 'ongoing_projects', type: 'project' },
  { key: 'completed_projects', type: 'project' },
  { key: 'professors', type: 'professor' },
]

const isOpen = (section, item) =>
  section.type === 'lab' ? Boolean(item.open_for_partnership) : Boolean(item.lab?.open_for_partnership)

const sections = computed(() =>
  SECTIONS.filter((section) => !props.type || section.type === props.type).map((section) => ({
    ...section,
    items: (props.results[section.key] ?? []).filter((item) => !props.openOnly || isOpen(section, item)),
  })),
)

const scrollToSection = (key) => document.getElementById(key)?.scrollIntoView({ behavior: 'smooth', block: 'start' })

const target = ref(null)
const modalOpen = computed({
  get: () => target.value !== null,
  set: (open) => {
    if (!open) target.value = null
  },
})
</script>

<template>
  <div>
    <nav class="flex flex-wrap gap-2 mb-10" :aria-label="t('searchResults.jumpTo')">
      <a
        v-for="section in sections"
        :key="section.key"
        :href="`#${section.key}`"
        @click.prevent="scrollToSection(section.key)"
        class="inline-flex items-center gap-2 rounded-full bg-white/80 border border-white px-4 py-2 text-sm font-semibold text-[#1a2744] shadow-[0_8px_20px_rgba(26,39,68,0.05)] hover:text-[#2c4deb] transition-colors"
      >
        {{ t(`searchResults.sections.${section.key}`) }}
        <span class="min-w-6 px-1.5 py-0.5 rounded-full text-xs text-center" :class="section.items.length ? 'bg-[#2c4deb] text-white' : 'bg-[#f3f4f6] text-[#8a99b5]'">
          {{ section.items.length }}
        </span>
      </a>
    </nav>

    <div class="flex flex-col gap-14">
      <section v-for="section in sections" :id="section.key" :key="section.key" class="scroll-mt-28">
        <h2 class="m-0 mb-6 flex items-center gap-3 text-2xl md:text-3xl font-extrabold text-[#1a2744]">
          {{ t(`searchResults.sections.${section.key}`) }}
          <span class="text-base font-bold text-[#8a99b5]">{{ section.items.length }}</span>
        </h2>
        <div v-if="section.items.length" class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5">
          <SearchResultCard
            v-for="item in section.items"
            :key="item.id"
            :type="section.type"
            :item="item"
            @propose="target = $event"
          />
        </div>
        <p v-else class="m-0 rounded-[20px] border border-dashed border-gray-300 bg-white/50 px-6 py-5 text-[#8a99b5]">
          {{ t('searchResults.sectionEmpty') }}
        </p>
      </section>
    </div>

    <PartnerRequestModal
      v-model:open="modalOpen"
      :target-type="target?.type ?? 'general'"
      :target-id="target?.id ?? null"
      :target-label="target?.label ?? ''"
    />
  </div>
</template>
