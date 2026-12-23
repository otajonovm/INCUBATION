<script setup>
import { computed, ref, watch } from 'vue'
import { storageImageUrl } from '../../utils/media'

const props = defineProps({
  name: { type: String, required: true },
  photo: { type: String, default: '' },
})

const failed = ref(false)
watch(() => props.photo, () => (failed.value = false))

const initials = computed(() =>
  props.name
    .split(/\s+/)
    .filter(Boolean)
    .slice(0, 2)
    .map((part) => part[0])
    .join('')
    .toUpperCase(),
)
</script>

<template>
  <div class="shrink-0 overflow-hidden rounded-full bg-linear-to-br from-[#2c4deb] to-[#5e73ff] text-white font-extrabold flex items-center justify-center">
    <img v-if="photo && !failed" :src="storageImageUrl(photo)" :alt="name" class="w-full h-full object-cover" @error="failed = true" />
    <span v-else>{{ initials }}</span>
  </div>
</template>
