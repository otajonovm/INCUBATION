<script setup>
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import ProjectCard from '../components/catalog/ProjectCard.vue'
import FilterChips from '../components/catalog/FilterChips.vue'
import EmptyState from '../components/catalog/EmptyState.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { useQueryFilter, useQueryUpdate } from '../composables/useQueryFilter'
import { fetchProjects } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'
import { hasTag, tagOptions } from '../utils/catalog'

const STATUSES = ['ongoing', 'completed']

const { t } = useI18n()
const { tr } = useLocalize()
const { data: projects } = useRemoteData(() => fetchProjects(), localCatalog.projects())

const updateQuery = useQueryUpdate()
const status = useQueryFilter('status', 'ongoing')
const tag = useQueryFilter('tag')
const year = useQueryFilter('year')

const activeStatus = computed(() => (STATUSES.includes(status.value) ? status.value : 'ongoing'))
const statusCounts = computed(() =>
  Object.fromEntries(STATUSES.map((value) => [value, projects.value.filter((project) => project.status === value).length])),
)
const inStatus = computed(() => projects.value.filter((project) => project.status === activeStatus.value))

const tags = computed(() => tagOptions(inStatus.value, tr))
const years = computed(() => [...new Set(inStatus.value.map((project) => project.year).filter(Boolean))].sort((a, b) => b - a))

const filteredProjects = computed(() =>
  inStatus.value.filter((project) => hasTag(project, tag.value) && (!year.value || String(project.year) === year.value)),
)

const resetFilters = () => updateQuery({ tag: '', year: '' })
const selectStatus = (value) => updateQuery({ status: value === 'ongoing' ? '' : value, tag: '', year: '' })
</script>

<template>
  <PageLayout :title="t('projectsPage.title')" :subtitle="t('projectsPage.subtitle')" :eyebrow="t('nav.activity')">
    <div class="inline-flex flex-wrap gap-1 p-1.5 mb-10 rounded-full bg-white/80 backdrop-blur-md border border-white shadow-[0_10px_30px_rgba(26,39,68,0.06)]" role="tablist">
      <button
        v-for="value in STATUSES"
        :key="value"
        type="button"
        role="tab"
        :aria-selected="activeStatus === value"
        class="inline-flex items-center gap-2 px-6 py-3 rounded-full font-bold transition-all"
        :class="activeStatus === value ? 'bg-[#1a2744] text-white shadow-[0_8px_20px_rgba(26,39,68,0.2)]' : 'text-[#53627f] hover:text-[#1a2744]'"
        @click="selectStatus(value)"
      >
        {{ t(`projectsPage.tabs.${value}`) }}
        <span class="min-w-6 px-1.5 py-0.5 rounded-full text-xs" :class="activeStatus === value ? 'bg-white/15' : 'bg-[#f3f4f6]'">
          {{ statusCounts[value] }}
        </span>
      </button>
    </div>

    <div class="flex flex-col lg:flex-row lg:items-end justify-between gap-6 mb-10">
      <FilterChips v-model="tag" :label="t('catalog.direction')" :all-label="t('catalog.all')" :options="tags" />
      <label v-if="years.length" class="shrink-0 flex flex-col gap-3 lg:w-[200px]">
        <span class="text-xs font-bold uppercase tracking-wider text-[#8a99b5]">{{ t('catalog.year') }}</span>
        <select v-model="year" class="form-input">
          <option value="">{{ t('catalog.allYears') }}</option>
          <option v-for="value in years" :key="value" :value="String(value)">{{ value }}</option>
        </select>
      </label>
    </div>

    <div v-if="filteredProjects.length" class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-6">
      <ProjectCard
        v-for="(project, index) in filteredProjects"
        :key="project.id"
        v-motion
        :project="project"
        :initial="{ opacity: 0, y: 30 }"
        :visible="{ opacity: 1, y: 0, transition: { duration: 600, delay: (index % 3) * 120 } }"
      />
    </div>
    <EmptyState v-else :message="t('catalog.noResults')" :action-label="t('catalog.resetFilters')" @action="resetFilters" />
  </PageLayout>
</template>
