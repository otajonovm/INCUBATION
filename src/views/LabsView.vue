<script setup>
import { computed, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import LabCard from '../components/catalog/LabCard.vue'
import FilterChips from '../components/catalog/FilterChips.vue'
import EmptyState from '../components/catalog/EmptyState.vue'
import PartnerRequestModal from '../components/forms/PartnerRequestModal.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { useQueryFilter, useQueryUpdate } from '../composables/useQueryFilter'
import { fetchLabs } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'
import { hasTag, tagOptions } from '../utils/catalog'

const { t } = useI18n()
const { tr } = useLocalize()
const { data: labs } = useRemoteData(fetchLabs, localCatalog.labs())

const updateQuery = useQueryUpdate()
const tag = useQueryFilter('tag')
const openOnly = useQueryFilter('open')
const partnerModalOpen = ref(false)

const tags = computed(() => tagOptions(labs.value, tr))
const filteredLabs = computed(() =>
  labs.value.filter((lab) => hasTag(lab, tag.value) && (!openOnly.value || lab.open_for_partnership)),
)

const resetFilters = () => updateQuery({ tag: '', open: '' })
</script>

<template>
  <PageLayout :title="t('labsPage.title')" :subtitle="t('labsPage.subtitle')" :eyebrow="t('nav.activity')">
    <div class="flex flex-col lg:flex-row lg:items-end justify-between gap-6 mb-10">
      <FilterChips v-model="tag" :label="t('catalog.direction')" :all-label="t('catalog.all')" :options="tags" />
      <label class="shrink-0 inline-flex items-center gap-3 cursor-pointer select-none text-sm font-semibold text-[#1a2744]">
        <input
          type="checkbox"
          class="w-5 h-5 accent-[#2c4deb]"
          :checked="Boolean(openOnly)"
          @change="openOnly = $event.target.checked ? '1' : ''"
        />
        {{ t('labsPage.openOnly') }}
      </label>
    </div>

    <div v-if="filteredLabs.length" class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-6">
      <LabCard
        v-for="(lab, index) in filteredLabs"
        :key="lab.id"
        v-motion
        :lab="lab"
        :initial="{ opacity: 0, y: 30 }"
        :visible="{ opacity: 1, y: 0, transition: { duration: 600, delay: (index % 3) * 120 } }"
      />
    </div>
    <EmptyState v-else :message="t('catalog.noResults')" :action-label="t('catalog.resetFilters')" @action="resetFilters" />

    <div class="relative mt-16 overflow-hidden rounded-[32px] bg-[#070511] text-white p-8 md:p-12">
      <div class="pointer-events-none absolute -right-20 -top-20 w-80 h-80 rounded-full bg-[radial-gradient(circle_at_center,rgba(94,115,255,0.45),transparent_60%)] blur-[40px]"></div>
      <div class="relative flex flex-col md:flex-row md:items-center justify-between gap-6">
        <div>
          <h2 class="m-0 text-2xl md:text-3xl font-extrabold">{{ t('labsPage.ctaTitle') }}</h2>
          <p class="m-0 mt-3 text-white/75 max-w-2xl">{{ t('labsPage.ctaText') }}</p>
        </div>
        <button
          type="button"
          class="group shrink-0 inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] px-7 py-3.5 font-bold shadow-[0_10px_30px_rgba(255,98,36,0.35)] hover:-translate-y-1 transition-all"
          @click="partnerModalOpen = true"
        >
          {{ t('partnerRequest.button') }}
          <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
        </button>
      </div>
    </div>

    <PartnerRequestModal v-model:open="partnerModalOpen" />
  </PageLayout>
</template>
