<script setup>
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import IconCard from '../components/common/IconCard.vue'
import AppIcon from '../components/common/AppIcon.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchServices } from '../services/departmentApi'
import { services as fallbackServices } from '../data/departmentFallback'

const { t } = useI18n()
const { tr } = useLocalize()
const { data: services } = useRemoteData(fetchServices, fallbackServices)
</script>

<template>
  <PageLayout :title="t('servicesPage.title')" :subtitle="t('servicesPage.subtitle')" :eyebrow="t('nav.department')">
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <div
        v-for="(service, index) in services"
        :key="service.id"
        v-motion
        :initial="{ opacity: 0, y: 30 }"
        :visible="{ opacity: 1, y: 0, transition: { duration: 600, delay: (index % 3) * 120 } }"
      >
        <IconCard :icon="service.icon" :title="tr(service.title)" :description="tr(service.description)" />
      </div>
    </div>

    <div class="relative mt-16 overflow-hidden rounded-[32px] bg-[#070511] text-white p-8 md:p-12">
      <div class="pointer-events-none absolute -right-20 -top-20 w-80 h-80 rounded-full bg-[radial-gradient(circle_at_center,rgba(255,98,36,0.45),transparent_60%)] blur-[40px]"></div>
      <div class="relative flex flex-col md:flex-row md:items-center justify-between gap-6">
        <div>
          <h2 class="m-0 text-2xl md:text-3xl font-extrabold">{{ t('servicesPage.ctaTitle') }}</h2>
          <p class="m-0 mt-3 text-white/75 max-w-2xl">{{ t('servicesPage.ctaText') }}</p>
        </div>
        <RouterLink to="/contact" class="group shrink-0 inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] px-7 py-3.5 font-bold shadow-[0_10px_30px_rgba(255,98,36,0.35)] hover:-translate-y-1 transition-all">
          {{ t('servicesPage.ctaButton') }}
          <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
        </RouterLink>
      </div>
    </div>
  </PageLayout>
</template>
