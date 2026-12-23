<script setup>
defineProps({
  type: { type: String, default: 'error', validator: (value) => ['error', 'success'].includes(value) },
  message: { type: String, default: '' },
})
</script>

<template>
  <div
    v-if="message"
    class="rounded-xl p-4 font-medium"
    :class="type === 'success' ? 'bg-emerald-50 text-emerald-700' : 'bg-red-50 text-red-600'"
    :role="type === 'success' ? 'status' : 'alert'"
  >
    {{ message }}
  </div>
</template>
