<script setup>
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import IconCard from '../components/common/IconCard.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchActivityAreas } from '../services/departmentApi'
import { activityAreas as fallbackAreas } from '../data/departmentFallback'

const { t } = useI18n()
const { tr } = useLocalize()
const { data: areas } = useRemoteData(fetchActivityAreas, fallbackAreas)
</script>

<template>
  <PageLayout :title="t('areasPage.title')" :subtitle="t('areasPage.subtitle')" :eyebrow="t('nav.department')">
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
      <div
        v-for="(area, index) in areas"
        :key="area.id"
        v-motion
        :initial="{ opacity: 0, y: 30 }"
        :visible="{ opacity: 1, y: 0, transition: { duration: 600, delay: (index % 2) * 120 } }"
      >
        <IconCard :icon="area.icon" :title="tr(area.title)" :description="tr(area.description)" :index="index" />
      </div>
    </div>

    <div class="mt-16 flex flex-col sm:flex-row items-center justify-between gap-6 rounded-[28px] bg-white/80 backdrop-blur-md border border-white p-8 shadow-[0_15px_30px_rgba(0,0,0,0.04)]">
      <p class="m-0 text-lg font-semibold text-[#1a2744]">{{ t('areasPage.ctaText') }}</p>
      <RouterLink to="/services" class="shrink-0 inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#2c4deb] to-[#5e73ff] text-white px-7 py-3.5 font-bold shadow-[0_10px_30px_rgba(94,115,255,0.3)] hover:-translate-y-1 transition-all">
        {{ t('areasPage.ctaButton') }}
      </RouterLink>
    </div>
  </PageLayout>
</template>
