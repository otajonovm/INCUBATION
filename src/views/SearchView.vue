<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import SmartSearchBar from '../components/search/SmartSearchBar.vue'
import SearchFilters from '../components/search/SearchFilters.vue'
import SearchPanel from '../components/search/SearchPanel.vue'
import { useQueryFilter } from '../composables/useQueryFilter'

const TYPES = ['lab', 'project', 'professor']
const CATALOG_LINKS = [
  { to: '/labs', icon: 'flask', key: 'labs' },
  { to: '/projects', icon: 'rocket', key: 'projects' },
  { to: '/professors', icon: 'users', key: 'professors' },
]

const route = useRoute()
const { t } = useI18n()

const query = computed(() => (typeof route.query.q === 'string' ? route.query.q.trim() : ''))
const typeParam = useQueryFilter('type')
const openParam = useQueryFilter('open')

const type = computed({
  get: () => (TYPES.includes(typeParam.value) ? typeParam.value : ''),
  set: (value) => (typeParam.value = value),
})
const openOnly = computed({
  get: () => openParam.value === '1',
  set: (value) => (openParam.value = value ? '1' : ''),
})
</script>

<template>
  <PageLayout
    :title="t('searchPage.title')"
    :subtitle="query ? t('searchPage.resultsFor', { query }) : t('searchPage.subtitle')"
    :eyebrow="t('nav.partners')"
  >
    <SmartSearchBar variant="light" class="max-w-4xl mx-auto mb-12" />

    <template v-if="query">
      <SearchFilters v-model:type="type" v-model:open-only="openOnly" class="mb-8" />
      <SearchPanel :query="query" :type="type" :open-only="openOnly" />
    </template>

    <div v-else class="max-w-3xl mx-auto text-center">
      <p class="m-0 mb-8 text-lg text-[#53627f]">{{ t('searchPage.idleText') }}</p>
      <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
        <RouterLink
          v-for="link in CATALOG_LINKS"
          :key="link.to"
          :to="link.to"
          class="flex flex-col items-center gap-3 rounded-[24px] bg-white/80 border border-white p-6 font-bold text-[#1a2744] shadow-[0_15px_30px_rgba(26,39,68,0.05)] hover:-translate-y-1 hover:text-[#2c4deb] transition-all"
        >
          <span class="w-12 h-12 rounded-2xl bg-linear-to-br from-[#2c4deb] to-[#5e73ff] text-white flex items-center justify-center">
            <AppIcon :name="link.icon" class="w-6 h-6" />
          </span>
          {{ t(`nav.items.${link.key}`) }}
        </RouterLink>
      </div>
    </div>
  </PageLayout>
</template>
