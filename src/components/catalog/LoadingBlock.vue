<script setup>
import { useI18n } from 'vue-i18n'

const { t } = useI18n()
</script>

<template>
  <div class="flex items-center justify-center gap-3 py-24 text-[#53627f]" role="status">
    <span class="w-6 h-6 rounded-full border-[3px] border-[#5e73ff]/25 border-t-[#5e73ff] animate-spin"></span>
    {{ t('common.loading') }}
  </div>
</template>
