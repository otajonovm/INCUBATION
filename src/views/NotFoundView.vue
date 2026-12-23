<script setup>
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'

const { t } = useI18n()
</script>

<template>
  <PageLayout :title="t('notFoundPage.title')" :subtitle="t('notFoundPage.subtitle')">
    <div class="text-center">
      <p class="m-0 text-[120px] md:text-[160px] font-black leading-none bg-clip-text text-transparent bg-linear-to-r from-[#1a2744] to-[#2c4deb]">404</p>
      <RouterLink to="/" class="mt-6 inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#2c4deb] to-[#5e73ff] text-white px-7 py-3.5 font-bold">{{ t('notFoundPage.backHome') }}</RouterLink>
    </div>
  </PageLayout>
</template>
