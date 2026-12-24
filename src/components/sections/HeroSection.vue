<script setup>
import { computed, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'
import ApplicationModal from '../forms/ApplicationModal.vue'
import SmartSearchBar from '../search/SmartSearchBar.vue'
import { useRemoteData } from '../../composables/useRemoteData'
import { useLocalize } from '../../composables/useLocalize'
import { fetchDepartmentInfo } from '../../services/departmentApi'
import { departmentInfo as fallbackInfo } from '../../data/departmentFallback'

const props = defineProps({
  hero: {
    type: Object,
    required: true,
  },
})

const { t } = useI18n()
const { tr } = useLocalize()
const { data: info } = useRemoteData(fetchDepartmentInfo, fallbackInfo)
const applicationOpen = ref(false)
const heroTitle = computed(() => tr(info.value?.name) || props.hero.title)
</script>

<template>
  <section class="relative min-h-screen bg-[#070511] text-white pt-[110px] pb-24 overflow-hidden flex flex-col justify-center">
    <div class="absolute inset-0 z-0 overflow-hidden bg-[#070511]">
      <video autoplay muted loop playsinline class="w-full h-full object-cover opacity-40" poster="https://images.unsplash.com/photo-1451187580459-43490279c0fa">
        <source src="https://assets.mixkit.co/videos/preview/mixkit-abstract-technology-connection-lines-in-space-20078-large.mp4" type="video/mp4">
      </video>
      <div class="absolute inset-0 bg-[#070511]/70 backdrop-blur-[2px]"></div>
    </div>

    <div class="pointer-events-none absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[900px] h-[900px] rounded-full border border-white/5 opacity-50 z-0"></div>
    <div class="pointer-events-none absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[1200px] h-[1200px] rounded-full border border-white/5 opacity-30 z-0"></div>
    <div class="pointer-events-none absolute top-[60%] left-1/2 -translate-x-1/2 -translate-y-1/2 w-[700px] h-[500px] rounded-full bg-[radial-gradient(circle_at_center,rgba(94,115,255,0.45),transparent_60%)] opacity-70 z-0 blur-[60px]"></div>
    <div class="pointer-events-none absolute top-1/3 right-[10%] w-[400px] h-[400px] rounded-full bg-[radial-gradient(circle_at_center,rgba(255,138,0,0.35),transparent_60%)] opacity-60 z-0 blur-[60px]"></div>

    <div class="relative z-10 mx-auto w-full max-w-5xl px-4 md:px-6 flex flex-col items-center text-center">
      <span
        v-motion
        :initial="{ opacity: 0, y: 20 }"
        :enter="{ opacity: 1, y: 0, transition: { duration: 600 } }"
        class="inline-flex items-center gap-2 rounded-full border border-white/15 bg-white/5 backdrop-blur-md px-4 py-1.5 text-xs md:text-sm font-semibold text-white/85 mb-6"
      >
        <span class="w-2 h-2 rounded-full bg-[#ff6224] animate-pulse"></span>
        {{ hero.badge }}
      </span>

      <h1
        v-motion
        :initial="{ opacity: 0, y: 40 }"
        :enter="{ opacity: 1, y: 0, transition: { duration: 800, type: 'spring' } }"
        class="m-0 mb-5 text-3xl sm:text-4xl md:text-5xl lg:text-[60px] font-extrabold tracking-tight leading-[1.12] drop-shadow-lg"
      >
        {{ heroTitle }}
      </h1>

      <p
        v-motion
        :initial="{ opacity: 0, y: 30 }"
        :enter="{ opacity: 1, y: 0, transition: { delay: 150, duration: 800 } }"
        class="mb-10 text-white/80 text-base sm:text-lg md:text-xl leading-relaxed max-w-3xl font-medium"
      >
        {{ hero.description }}
      </p>

      <SmartSearchBar
        v-motion
        :initial="{ opacity: 0, y: 30, scale: 0.97 }"
        :enter="{ opacity: 1, y: 0, scale: 1, transition: { delay: 300, duration: 700 } }"
        class="max-w-3xl"
      />

      <div
        v-motion
        :initial="{ opacity: 0, y: 20 }"
        :enter="{ opacity: 1, y: 0, transition: { delay: 650, duration: 700 } }"
        class="mt-12 flex flex-col sm:flex-row items-center gap-3 sm:gap-4"
      >
        <RouterLink
          to="/about"
          class="group inline-flex items-center gap-2 rounded-full bg-white text-[#070511] px-7 py-3.5 font-bold hover:-translate-y-1 transition-all duration-300 shadow-[0_10px_30px_rgba(255,255,255,0.15)]"
        >
          {{ hero.primaryCta }}
          <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
        </RouterLink>
        <button
          type="button"
          class="inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] px-7 py-3.5 font-bold text-white shadow-[0_10px_30px_rgba(255,98,36,0.4)] hover:-translate-y-1 transition-all duration-300"
          @click="applicationOpen = true"
        >
          <AppIcon name="rocket" class="w-5 h-5" />
          {{ t('application.cta') }}
        </button>
        <RouterLink
          to="/contact"
          class="inline-flex items-center gap-2 rounded-full border border-white/25 bg-white/5 backdrop-blur-md px-7 py-3.5 font-bold text-white hover:bg-white/15 hover:-translate-y-1 transition-all duration-300"
        >
          {{ hero.secondaryCta }}
        </RouterLink>
      </div>
    </div>

    <ApplicationModal v-model:open="applicationOpen" />
  </section>
</template>
