<script setup>
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'
import { useLocalize } from '../../composables/useLocalize'
import { formatDateRange, formatDay, formatMonthYear } from '../../utils/format'

defineProps({
  conference: { type: Object, required: true },
  detailed: { type: Boolean, default: false },
})

const { t, locale } = useI18n()
const { tr } = useLocalize()
</script>

<template>
  <article
    class="flex gap-5 rounded-[24px] p-5"
    :class="conference.status === 'past' ? 'bg-white border border-gray-100 text-[#1a2744]' : 'bg-[#070511] text-white shadow-[0_15px_30px_rgba(7,5,17,0.25)]'"
  >
    <div
      class="shrink-0 w-[76px] rounded-2xl flex flex-col items-center justify-center py-3"
      :class="conference.status === 'past' ? 'bg-[#f3f4f6] text-[#53627f]' : 'bg-linear-to-br from-[#ff6224] to-[#ff4200] text-white'"
    >
      <span class="text-3xl font-black leading-none">{{ formatDay(conference.starts_on) }}</span>
      <span class="mt-1 text-[11px] font-semibold uppercase text-center leading-tight opacity-85">{{ formatMonthYear(conference.starts_on, locale) }}</span>
    </div>
    <div class="min-w-0 flex-1">
      <h3 class="m-0 font-bold leading-snug" :class="detailed ? 'text-xl' : 'text-base line-clamp-3'">{{ tr(conference.title) }}</h3>
      <p v-if="detailed" class="m-0 mt-2 flex items-center gap-1.5 text-sm opacity-70">
        <AppIcon name="calendar" class="w-4 h-4 shrink-0" />
        {{ formatDateRange(conference.starts_on, conference.ends_on, locale) }}
      </p>
      <p v-if="conference.location" class="m-0 mt-2 flex items-center gap-1.5 text-sm opacity-70">
        <AppIcon name="map-pin" class="w-4 h-4 shrink-0" />
        {{ tr(conference.location) }}
      </p>
      <p v-if="detailed && conference.description" class="m-0 mt-3 leading-relaxed opacity-80">{{ tr(conference.description) }}</p>
      <a
        v-if="conference.registration_url && conference.status !== 'past'"
        :href="conference.registration_url"
        target="_blank"
        rel="noopener noreferrer"
        class="inline-flex items-center gap-1 mt-3 text-sm font-bold text-[#ff8a4c] hover:text-white transition-colors"
      >
        {{ t('homePage.highlights.register') }}
        <AppIcon name="arrow-up-right" class="w-3.5 h-3.5" />
      </a>
    </div>
  </article>
</template>
