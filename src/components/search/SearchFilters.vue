<script setup>
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import FilterChips from '../catalog/FilterChips.vue'

defineProps({
  showOpenOnly: { type: Boolean, default: true },
})

const type = defineModel('type', { type: String, default: '' })
const openOnly = defineModel('openOnly', { type: Boolean, default: false })
const { t } = useI18n()

const typeOptions = computed(() => ['lab', 'project', 'professor'].map((value) => ({ value, label: t(`searchResults.types.${value}`) })))
</script>

<template>
  <div class="flex flex-col md:flex-row md:items-end justify-between gap-5">
    <FilterChips v-model="type" :label="t('searchResults.typeLabel')" :all-label="t('catalog.all')" :options="typeOptions" />
    <label v-if="showOpenOnly" class="shrink-0 inline-flex items-center gap-3 cursor-pointer select-none text-sm font-semibold text-[#1a2744]">
      <input v-model="openOnly" type="checkbox" class="w-5 h-5 accent-[#2c4deb]" />
      {{ t('searchResults.openOnly') }}
    </label>
  </div>
</template>
