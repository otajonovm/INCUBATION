<script setup>
import { computed, ref } from 'vue'
import { useRoute } from 'vue-router'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import IconCard from '../components/common/IconCard.vue'
import SmartSearchBar from '../components/search/SmartSearchBar.vue'
import SearchFilters from '../components/search/SearchFilters.vue'
import SearchPanel from '../components/search/SearchPanel.vue'
import SearchResults from '../components/search/SearchResults.vue'
import PartnerRequestModal from '../components/forms/PartnerRequestModal.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useQueryFilter } from '../composables/useQueryFilter'
import { fetchLabs, fetchProfessors, fetchProjects } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'

const TYPES = ['lab', 'project', 'professor']
const STEPS = [
  { key: 'find', icon: 'search' },
  { key: 'choose', icon: 'target' },
  { key: 'propose', icon: 'handshake' },
]

const route = useRoute()
const { t } = useI18n()

const query = computed(() => (typeof route.query.q === 'string' ? route.query.q.trim() : ''))
const typeParam = useQueryFilter('type')
const openParam = useQueryFilter('open', '1')

const type = computed({
  get: () => (TYPES.includes(typeParam.value) ? typeParam.value : ''),
  set: (value) => (typeParam.value = value),
})
const openOnly = computed({
  get: () => openParam.value !== '0',
  set: (value) => (openParam.value = value ? '1' : '0'),
})

const { data: labs } = useRemoteData(fetchLabs, localCatalog.labs())
const { data: projects } = useRemoteData(() => fetchProjects(), localCatalog.projects())
const { data: professors } = useRemoteData(fetchProfessors, localCatalog.professors())

const catalog = computed(() => ({
  labs: labs.value,
  ongoing_projects: projects.value.filter((project) => project.status === 'ongoing'),
  completed_projects: projects.value.filter((project) => project.status === 'completed'),
  professors: professors.value,
}))

const generalRequestOpen = ref(false)
</script>

<template>
  <PageLayout :title="t('partnersPage.title')" :subtitle="t('partnersPage.subtitle')" :eyebrow="t('nav.partners')">
    <section class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-20">
      <IconCard
        v-for="(step, index) in STEPS"
        :key="step.key"
        :icon="step.icon"
        :index="index"
        :title="t(`partnersPage.steps.${step.key}.title`)"
        :description="t(`partnersPage.steps.${step.key}.text`)"
      />
    </section>

    <section id="find">
      <div class="max-w-3xl mx-auto text-center mb-8">
        <h2 class="m-0 text-3xl md:text-4xl font-extrabold text-[#1a2744]">{{ t('partnersPage.searchTitle') }}</h2>
        <p class="m-0 mt-3 text-lg text-[#53627f]">{{ t('partnersPage.searchText') }}</p>
      </div>
      <SmartSearchBar variant="light" to="/partners" class="max-w-4xl mx-auto mb-12" />

      <SearchFilters v-model:type="type" v-model:open-only="openOnly" class="mb-8" />

      <SearchPanel v-if="query" :query="query" :type="type" :open-only="openOnly" search-path="/partners" />
      <template v-else>
        <h3 class="m-0 mb-8 text-xl font-bold text-[#53627f]">
          {{ openOnly ? t('partnersPage.openCatalogTitle') : t('partnersPage.catalogTitle') }}
        </h3>
        <SearchResults :results="catalog" :type="type" :open-only="openOnly" />
      </template>
    </section>

    <div class="relative mt-20 overflow-hidden rounded-[32px] bg-[#070511] text-white p-8 md:p-12">
      <div class="pointer-events-none absolute -right-20 -top-20 w-80 h-80 rounded-full bg-[radial-gradient(circle_at_center,rgba(255,98,36,0.45),transparent_60%)] blur-[40px]"></div>
      <div class="relative flex flex-col md:flex-row md:items-center justify-between gap-6">
        <div>
          <h2 class="m-0 text-2xl md:text-3xl font-extrabold">{{ t('partnersPage.ctaTitle') }}</h2>
          <p class="m-0 mt-3 text-white/75 max-w-2xl">{{ t('partnersPage.ctaText') }}</p>
        </div>
        <button
          type="button"
          class="group shrink-0 inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] px-7 py-3.5 font-bold shadow-[0_10px_30px_rgba(255,98,36,0.35)] hover:-translate-y-1 transition-all"
          @click="generalRequestOpen = true"
        >
          {{ t('partnerRequest.button') }}
          <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
        </button>
      </div>
    </div>

    <PartnerRequestModal v-model:open="generalRequestOpen" />
  </PageLayout>
</template>
