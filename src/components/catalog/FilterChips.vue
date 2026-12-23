<script setup>
defineProps({
  label: { type: String, default: '' },
  allLabel: { type: String, required: true },
  options: { type: Array, default: () => [] },
})

const selected = defineModel({ type: String, default: '' })
</script>

<template>
  <div v-if="options.length" class="flex flex-col gap-3">
    <span v-if="label" class="text-xs font-bold uppercase tracking-wider text-[#8a99b5]">{{ label }}</span>
    <div class="flex flex-wrap gap-2" role="group" :aria-label="label || allLabel">
      <button
        v-for="option in [{ value: '', label: allLabel }, ...options]"
        :key="option.value"
        type="button"
        :aria-pressed="selected === option.value"
        class="px-4 py-2 rounded-full text-sm font-semibold border transition-all"
        :class="
          selected === option.value
            ? 'bg-[#1a2744] border-[#1a2744] text-white shadow-[0_8px_20px_rgba(26,39,68,0.2)]'
            : 'bg-white/80 border-gray-200 text-[#53627f] hover:border-[#5e73ff] hover:text-[#2c4deb]'
        "
        @click="selected = option.value"
      >
        {{ option.label }}
      </button>
    </div>
  </div>
</template>
