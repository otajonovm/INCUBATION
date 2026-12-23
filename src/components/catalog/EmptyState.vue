<script setup>
import AppIcon from '../common/AppIcon.vue'

defineProps({
  message: { type: String, required: true },
  actionLabel: { type: String, default: '' },
  actionTo: { type: String, default: '' },
})

const emit = defineEmits(['action'])
</script>

<template>
  <div class="flex flex-col items-center text-center gap-4 rounded-[28px] border border-dashed border-gray-300 bg-white/60 px-6 py-16">
    <AppIcon name="search" class="w-10 h-10 text-[#8a99b5]" />
    <p class="m-0 text-lg text-[#53627f]">{{ message }}</p>
    <RouterLink v-if="actionLabel && actionTo" :to="actionTo" class="font-bold text-[#2c4deb] hover:text-[#ff6224] transition-colors">
      {{ actionLabel }}
    </RouterLink>
    <button v-else-if="actionLabel" type="button" class="font-bold text-[#2c4deb] hover:text-[#ff6224] transition-colors" @click="emit('action')">
      {{ actionLabel }}
    </button>
  </div>
</template>
