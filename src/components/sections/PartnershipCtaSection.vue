<script setup>
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'

const { t } = useI18n()
</script>

<template>
  <section class="bg-[#f0f0f1] pb-24 md:pb-32">
    <div class="mx-auto w-full max-w-7xl px-4 md:px-6">
      <div
        v-motion
        :initial="{ opacity: 0, y: 40 }"
        :visible="{ opacity: 1, y: 0, transition: { duration: 800, type: 'spring' } }"
        class="relative overflow-hidden rounded-[36px] bg-[#070511] px-6 py-14 md:px-16 md:py-20 text-white"
      >
        <div class="pointer-events-none absolute -right-20 -top-20 w-[420px] h-[420px] rounded-full bg-[radial-gradient(circle_at_center,rgba(255,98,36,0.45),transparent_60%)] blur-[40px]"></div>
        <div class="pointer-events-none absolute -left-20 -bottom-32 w-[480px] h-[480px] rounded-full bg-[radial-gradient(circle_at_center,rgba(94,115,255,0.45),transparent_60%)] blur-[40px]"></div>

        <div class="relative z-10 grid grid-cols-1 lg:grid-cols-[1.4fr_1fr] gap-10 items-center">
          <div>
            <span class="inline-flex items-center gap-2 rounded-full border border-white/15 bg-white/5 px-4 py-1.5 text-xs md:text-sm font-semibold text-white/85 mb-5">
              <AppIcon name="handshake" class="w-4 h-4 text-[#ff8a4c]" />
              {{ t('homePage.cta.badge') }}
            </span>
            <h2 class="m-0 text-3xl md:text-5xl font-extrabold leading-[1.15]">{{ t('homePage.cta.title') }}</h2>
            <p class="mt-5 mb-0 text-white/75 text-base md:text-lg leading-relaxed max-w-2xl">{{ t('homePage.cta.description') }}</p>
          </div>

          <div class="flex flex-col sm:flex-row lg:flex-col gap-3 lg:items-end">
            <RouterLink
              to="/contact"
              class="group inline-flex items-center justify-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] px-8 py-4 font-bold shadow-[0_10px_30px_rgba(255,98,36,0.35)] hover:-translate-y-1 transition-all duration-300"
            >
              {{ t('homePage.cta.primary') }}
              <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
            </RouterLink>
            <RouterLink
              to="/partners"
              class="inline-flex items-center justify-center gap-2 rounded-full border border-white/25 bg-white/5 backdrop-blur-md px-8 py-4 font-bold hover:bg-white/15 transition-colors"
            >
              {{ t('homePage.cta.secondary') }}
            </RouterLink>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>
