<script setup>
import { useI18n } from 'vue-i18n'

defineProps({
  label: { type: String, required: true },
  accept: { type: String, default: '' },
  required: { type: Boolean, default: false },
  hint: { type: String, default: '' },
})

const file = defineModel({ type: File, default: null })
const { t } = useI18n()

const onChange = (event) => {
  file.value = event.target.files?.[0] ?? null
  event.target.value = ''
}
</script>

<template>
  <div class="flex flex-col gap-1.5">
    <span class="text-sm font-semibold text-[#1a2744]">{{ label }}<span v-if="required" class="text-[#ff6224]"> *</span></span>
    <label class="flex items-center gap-3 cursor-pointer rounded-xl border border-dashed border-gray-300 bg-[#f8f9fc] px-4 py-3 hover:border-[#5e73ff] hover:bg-white transition-colors">
      <span class="shrink-0 px-3 py-1.5 rounded-lg bg-white border border-gray-200 text-sm font-semibold text-[#1a2744]">{{ t('forms.chooseFile') }}</span>
      <span class="min-w-0 truncate text-sm text-[#53627f]">{{ file ? file.name : t('forms.noFile') }}</span>
      <input type="file" class="hidden" :accept="accept" @change="onChange" />
    </label>
    <span v-if="hint" class="text-xs text-[#8a99b5]">{{ hint }}</span>
  </div>
</template>
