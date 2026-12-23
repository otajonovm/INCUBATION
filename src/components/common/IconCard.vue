<script setup>
import AppIcon from './AppIcon.vue'

defineProps({
  icon: { type: String, default: 'sparkles' },
  title: { type: String, required: true },
  description: { type: String, default: '' },
  index: { type: Number, default: null },
})
</script>

<template>
  <article class="relative h-full bg-white/80 backdrop-blur-md border border-white rounded-[28px] p-7 md:p-8 shadow-[0_15px_30px_rgba(0,0,0,0.04)] transition-all duration-500 hover:-translate-y-2 hover:shadow-[0_25px_50px_rgba(44,77,235,0.10)] group overflow-hidden">
    <span v-if="index !== null" class="absolute top-6 right-7 text-5xl font-black text-[#1a2744]/5 select-none">{{ String(index + 1).padStart(2, '0') }}</span>
    <div class="w-14 h-14 rounded-2xl bg-linear-to-br from-[#2c4deb] to-[#5e73ff] text-white flex items-center justify-center mb-6 shadow-[0_10px_20px_rgba(94,115,255,0.3)] group-hover:scale-110 transition-transform duration-300">
      <AppIcon :name="icon" class="w-7 h-7" />
    </div>
    <h3 class="m-0 text-xl md:text-[22px] font-bold text-[#1a2744] mb-3 leading-snug">{{ title }}</h3>
    <p v-if="description" class="m-0 text-[#53627f] leading-relaxed">{{ description }}</p>
    <slot />
  </article>
</template>
