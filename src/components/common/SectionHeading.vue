<script setup>
import AppIcon from './AppIcon.vue'

defineProps({
  badge: { type: String, default: '' },
  title: { type: String, required: true },
  description: { type: String, default: '' },
  linkTo: { type: String, default: '' },
  linkLabel: { type: String, default: '' },
})
</script>

<template>
  <div
    v-motion
    :initial="{ opacity: 0, y: 30 }"
    :visible="{ opacity: 1, y: 0, transition: { duration: 700, type: 'spring' } }"
    class="flex flex-col md:flex-row md:items-end justify-between gap-6 mb-10 md:mb-14"
  >
    <div class="max-w-3xl">
      <span v-if="badge" class="inline-block px-4 py-1.5 rounded-full bg-[#2c4deb]/10 text-[#2c4deb] font-bold text-xs md:text-sm mb-4 tracking-wider uppercase">{{ badge }}</span>
      <h2 class="m-0 text-3xl md:text-5xl font-extrabold leading-[1.15] bg-clip-text text-transparent bg-linear-to-r from-[#1a2744] to-[#2c4deb] pb-1">{{ title }}</h2>
      <p v-if="description" class="mt-4 mb-0 text-[#53627f] text-base md:text-lg leading-relaxed">{{ description }}</p>
    </div>
    <RouterLink
      v-if="linkTo"
      :to="linkTo"
      class="group inline-flex items-center gap-2 shrink-0 text-[#1a2744] font-bold hover:text-[#2c4deb] transition-colors"
    >
      {{ linkLabel }}
      <span class="p-2 rounded-full bg-white border border-gray-200 shadow-sm group-hover:bg-[#2c4deb] group-hover:text-white group-hover:border-[#2c4deb] transition-colors">
        <AppIcon name="arrow-up-right" :stroke-width="2.5" class="w-4 h-4" />
      </span>
    </RouterLink>
  </div>
</template>
