<script setup>
import { useI18n } from 'vue-i18n'
import HeaderSection from '../sections/HeaderSection.vue'
import FooterSection from '../sections/FooterSection.vue'
import { useHomepageContent } from '../../composables/useHomepageContent'

const DEFAULT_IMAGE = 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=2000&q=70'

defineProps({
  title: { type: String, required: true },
  subtitle: { type: String, default: '' },
  eyebrow: { type: String, default: '' },
  eyebrowTo: { type: String, default: '' },
  image: { type: String, default: '' },
})

const { t } = useI18n()
const { content } = useHomepageContent()
</script>

<template>
  <div class="min-h-screen bg-[#ececef] text-[#1a2744] font-sans selection:bg-[#ff6224] selection:text-white flex flex-col">
    <HeaderSection :nav="content.nav" />

    <main class="overflow-x-hidden flex-1">
      <section class="relative pt-[120px] pb-16 md:pt-[160px] md:pb-24 overflow-hidden bg-[#070511]">
        <div class="absolute inset-0 z-0">
          <img :src="image || DEFAULT_IMAGE" alt="" class="w-full h-full object-cover opacity-20 scale-105" />
          <div class="absolute inset-0 bg-linear-to-b from-[#070511]/90 via-[#070511]/70 to-[#070511]"></div>
        </div>
        <div class="pointer-events-none absolute -right-40 top-1/2 -translate-y-1/2 w-[600px] h-[600px] rounded-full bg-[radial-gradient(circle_at_center,rgba(94,115,255,0.35),transparent_60%)] blur-[60px]"></div>

        <div class="relative z-10 mx-auto w-full max-w-7xl px-4 md:px-6">
          <div class="max-w-4xl" v-motion :initial="{ opacity: 0, y: 30 }" :enter="{ opacity: 1, y: 0, transition: { duration: 800, type: 'spring' } }">
            <nav class="text-[#ff6224] font-bold text-sm md:text-base tracking-wider uppercase mb-4 flex items-center gap-2" :aria-label="t('common.breadcrumb')">
              <RouterLink to="/" class="text-white/70 hover:text-white transition-colors">{{ t('common.home') }}</RouterLink>
              <template v-if="eyebrow">
                <span class="w-1 h-1 rounded-full bg-white/50"></span>
                <RouterLink v-if="eyebrowTo" :to="eyebrowTo" class="text-white/70 hover:text-white transition-colors">{{ eyebrow }}</RouterLink>
                <span v-else class="text-white/70">{{ eyebrow }}</span>
              </template>
              <span class="w-1 h-1 rounded-full bg-white/50"></span>
              <span>{{ title }}</span>
            </nav>
            <h1 class="text-4xl md:text-6xl font-black text-white leading-tight mb-6">{{ title }}</h1>
            <p v-if="subtitle" class="text-lg md:text-2xl text-white/85 font-medium max-w-3xl leading-relaxed">{{ subtitle }}</p>
          </div>
        </div>
      </section>

      <div class="mx-auto w-full max-w-7xl px-4 md:px-6 py-12 md:py-20">
        <slot />
      </div>
    </main>

    <FooterSection :footer="content.footer" />
  </div>
</template>
