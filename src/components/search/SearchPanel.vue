<script setup>
import { computed, ref } from 'vue'
import { useRoute } from 'vue-router'
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'
import LoadingBlock from '../catalog/LoadingBlock.vue'
import SearchResults from './SearchResults.vue'
import PartnerRequestModal from '../forms/PartnerRequestModal.vue'
import { useDepartmentSearch } from '../../composables/useDepartmentSearch'
import { normalizeSearch } from '../../services/localSearch'

const props = defineProps({
  query: { type: String, required: true },
  type: { type: String, default: '' },
  openOnly: { type: Boolean, default: false },
  searchPath: { type: String, default: '/search' },
})

const route = useRoute()
const { t } = useI18n()

const { results, meta, status, error, isFallback, suggestions, suggestionsAreSimilar, retry } = useDepartmentSearch({
  query: () => props.query,
  openOnly: () => props.openOnly,
})

const MAX_TERMS = 10
const expandedTerms = computed(() => {
  const query = normalizeSearch(props.query)
  return (meta.value?.terms ?? []).filter((term) => term !== query).slice(0, MAX_TERMS)
})

const suggestionLink = (label) => ({ path: props.searchPath, query: { ...route.query, q: label } })
const generalRequestOpen = ref(false)
</script>

<template>
  <div>
    <LoadingBlock v-if="status === 'loading'" />

    <div v-else-if="status === 'error'" class="flex flex-col items-center text-center gap-4 rounded-[28px] bg-red-50 border border-red-100 px-6 py-14" role="alert">
      <p class="m-0 text-lg font-bold text-red-600">{{ t('searchPage.errorTitle') }}</p>
      <p class="m-0 text-[#53627f]">{{ t('searchPage.errorText') }}</p>
      <p v-if="error?.message" class="m-0 text-xs text-[#8a99b5]">{{ error.message }}</p>
      <button type="button" class="rounded-full bg-[#1a2744] text-white px-6 py-3 font-bold hover:bg-[#2c4deb] transition-colors" @click="retry">
        {{ t('searchPage.retry') }}
      </button>
    </div>

    <template v-else-if="status === 'results' || status === 'empty'">
      <p v-if="isFallback" class="m-0 mb-6 flex items-center gap-2 rounded-2xl bg-amber-50 border border-amber-100 px-5 py-3 text-sm font-medium text-amber-700">
        <AppIcon name="sparkles" class="w-4 h-4 shrink-0" />
        {{ t('searchPage.fallbackNotice') }}
      </p>

      <div v-if="expandedTerms.length" class="mb-8 flex flex-wrap items-center gap-2 text-sm">
        <span class="font-semibold text-[#53627f]">{{ t('searchPage.expandedTerms') }}</span>
        <span v-for="term in expandedTerms" :key="term" class="rounded-full bg-[#2c4deb]/8 px-3 py-1 font-semibold text-[#2c4deb]">{{ term }}</span>
      </div>

      <SearchResults v-if="status === 'results'" :results="results" :type="type" :open-only="openOnly" />

      <div v-else class="flex flex-col items-center text-center gap-5 rounded-[28px] border border-dashed border-gray-300 bg-white/60 px-6 py-14">
        <AppIcon name="search" class="w-10 h-10 text-[#8a99b5]" />
        <div>
          <p class="m-0 text-xl font-bold text-[#1a2744]">{{ t('searchPage.emptyTitle', { query }) }}</p>
          <p class="m-0 mt-2 text-[#53627f]">{{ t('searchPage.emptyText') }}</p>
        </div>
        <div v-if="suggestions.length" class="flex flex-col items-center gap-3">
          <span class="text-sm font-semibold text-[#8a99b5]">
            {{ suggestionsAreSimilar ? t('searchPage.similarTags') : t('searchPage.popularTags') }}
          </span>
          <div class="flex flex-wrap justify-center gap-2">
            <RouterLink
              v-for="suggestion in suggestions"
              :key="suggestion.slug"
              :to="suggestionLink(suggestion.label)"
              class="rounded-full border border-gray-200 bg-white px-4 py-2 text-sm font-semibold text-[#1a2744] hover:border-[#5e73ff] hover:text-[#2c4deb] transition-colors"
            >
              {{ suggestion.label }}
            </RouterLink>
          </div>
        </div>
        <button
          type="button"
          class="inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] text-white px-6 py-3 font-bold shadow-[0_10px_30px_rgba(255,98,36,0.3)] hover:-translate-y-0.5 transition-all"
          @click="generalRequestOpen = true"
        >
          <AppIcon name="handshake" class="w-5 h-5" />
          {{ t('searchPage.generalRequest') }}
        </button>
      </div>
    </template>

    <PartnerRequestModal v-model:open="generalRequestOpen" />
  </div>
</template>
