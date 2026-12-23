<script setup>
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchPortfolio } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'

const STEPS = [
  { key: 'problem', icon: 'target', accent: 'bg-red-50 text-red-500' },
  { key: 'solution', icon: 'cpu', accent: 'bg-[#2c4deb]/10 text-[#2c4deb]' },
  { key: 'result', icon: 'sparkles', accent: 'bg-emerald-50 text-emerald-600' },
]

const { t } = useI18n()
const { tr } = useLocalize()
const { data: items } = useRemoteData(fetchPortfolio, localCatalog.portfolio())
</script>

<template>
  <PageLayout :title="t('portfolioPage.title')" :subtitle="t('portfolioPage.subtitle')" :eyebrow="t('nav.activity')">
    <div class="flex flex-col gap-8">
      <article
        v-for="(item, index) in items"
        :key="item.id"
        v-motion
        :initial="{ opacity: 0, y: 30 }"
        :visible="{ opacity: 1, y: 0, transition: { duration: 600, delay: 100 } }"
        class="rounded-[32px] bg-white/80 backdrop-blur-md border border-white p-7 md:p-10 shadow-[0_15px_40px_rgba(26,39,68,0.06)]"
      >
        <header class="flex flex-col md:flex-row md:items-start justify-between gap-4 mb-8">
          <div>
            <span class="text-sm font-bold text-[#ff6224]">#{{ String(index + 1).padStart(2, '0') }}</span>
            <h2 class="m-0 mt-2 text-2xl md:text-3xl font-extrabold text-[#1a2744] leading-tight">{{ tr(item.title) }}</h2>
          </div>
          <div class="flex flex-wrap gap-2 md:justify-end shrink-0">
            <span v-if="item.client" class="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-[#f3f4f6] text-sm font-semibold text-[#1a2744]">
              <AppIcon name="building" class="w-4 h-4 text-[#53627f]" />
              {{ tr(item.client) }}
            </span>
            <span v-if="item.year" class="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-[#f3f4f6] text-sm font-semibold text-[#1a2744]">
              <AppIcon name="calendar" class="w-4 h-4 text-[#53627f]" />
              {{ item.year }}
            </span>
          </div>
        </header>

        <ol class="m-0 p-0 list-none grid grid-cols-1 md:grid-cols-3 gap-5">
          <li v-for="(step, stepIndex) in STEPS" :key="step.key" class="relative rounded-[24px] bg-[#f8f9fc] p-6">
            <div class="flex items-center gap-3 mb-4">
              <span class="w-11 h-11 rounded-2xl flex items-center justify-center" :class="step.accent">
                <AppIcon :name="step.icon" class="w-5 h-5" />
              </span>
              <h3 class="m-0 text-sm font-extrabold uppercase tracking-wider text-[#1a2744]">{{ t(`portfolioPage.${step.key}`) }}</h3>
            </div>
            <p class="m-0 text-[#53627f] leading-relaxed" :class="step.key === 'result' && 'font-bold text-[#1a2744]'">{{ tr(item[step.key]) }}</p>
            <AppIcon
              v-if="stepIndex < STEPS.length - 1"
              name="arrow-right"
              class="hidden md:block absolute top-1/2 -right-[18px] -translate-y-1/2 z-10 w-6 h-6 p-1 rounded-full bg-white text-[#8a99b5] shadow"
            />
          </li>
        </ol>
      </article>
    </div>
  </PageLayout>
</template>
