<script setup>
import { useI18n } from 'vue-i18n'

defineProps({
  project: { type: Object, required: true },
})

const { t } = useI18n()
</script>

<template>
  <div class="flex flex-wrap items-center gap-2">
    <span
      class="px-3 py-1 rounded-full text-xs font-bold uppercase tracking-wide"
      :class="project.status === 'ongoing' ? 'bg-emerald-50 text-emerald-600' : 'bg-gray-100 text-gray-600'"
    >
      {{ t(`projectStatus.${project.status}`) }}
    </span>
    <span v-if="project.kind" class="px-3 py-1 rounded-full text-xs font-bold uppercase tracking-wide bg-[#2c4deb]/10 text-[#2c4deb]">
      {{ t(`projectKind.${project.kind}`) }}
    </span>
    <span v-if="project.year" class="ml-auto text-sm font-semibold text-[#8a99b5]">{{ project.year }}</span>
  </div>
</template>
