<script setup>
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import ProfessorCard from '../components/catalog/ProfessorCard.vue'
import FilterChips from '../components/catalog/FilterChips.vue'
import EmptyState from '../components/catalog/EmptyState.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { useQueryFilter, useQueryUpdate } from '../composables/useQueryFilter'
import { fetchProfessors } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'
import { hasTag, itemKey, tagOptions } from '../utils/catalog'

const { t } = useI18n()
const { tr } = useLocalize()
const { data: professors } = useRemoteData(fetchProfessors, localCatalog.professors())

const updateQuery = useQueryUpdate()
const tag = useQueryFilter('tag')
const lab = useQueryFilter('lab')

const tags = computed(() => tagOptions(professors.value, tr))
const labs = computed(() => {
  const labels = new Map()
  professors.value.forEach((professor) => professor.lab && labels.set(itemKey(professor.lab), tr(professor.lab.name)))
  return [...labels].map(([value, label]) => ({ value, label }))
})

const filteredProfessors = computed(() =>
  professors.value.filter((professor) => hasTag(professor, tag.value) && (!lab.value || itemKey(professor.lab) === lab.value)),
)

const resetFilters = () => updateQuery({ tag: '', lab: '' })
</script>

<template>
  <PageLayout :title="t('professorsPage.title')" :subtitle="t('professorsPage.subtitle')" :eyebrow="t('nav.activity')">
    <div class="flex flex-col lg:flex-row lg:items-end justify-between gap-6 mb-10">
      <FilterChips v-model="tag" :label="t('catalog.direction')" :all-label="t('catalog.all')" :options="tags" />
      <label v-if="labs.length" class="shrink-0 flex flex-col gap-3 lg:w-[300px]">
        <span class="text-xs font-bold uppercase tracking-wider text-[#8a99b5]">{{ t('catalog.lab') }}</span>
        <select v-model="lab" class="form-input">
          <option value="">{{ t('catalog.allLabs') }}</option>
          <option v-for="option in labs" :key="option.value" :value="option.value">{{ option.label }}</option>
        </select>
      </label>
    </div>

    <div v-if="filteredProfessors.length" class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-6">
      <ProfessorCard
        v-for="(professor, index) in filteredProfessors"
        :key="professor.id"
        v-motion
        :professor="professor"
        :initial="{ opacity: 0, y: 30 }"
        :visible="{ opacity: 1, y: 0, transition: { duration: 600, delay: (index % 3) * 120 } }"
      />
    </div>
    <EmptyState v-else :message="t('catalog.noResults')" :action-label="t('catalog.resetFilters')" @action="resetFilters" />
  </PageLayout>
</template>
