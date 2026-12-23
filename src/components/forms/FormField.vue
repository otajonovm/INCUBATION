<script setup>
defineProps({
  label: { type: String, required: true },
  required: { type: Boolean, default: false },
})
</script>

<template>
  <label class="flex flex-col gap-1.5">
    <span class="text-sm font-semibold text-[#1a2744]">{{ label }}<span v-if="required" class="text-[#ff6224]"> *</span></span>
    <slot />
  </label>
</template>
