<script setup>
import { computed } from 'vue'
import AppIcon from '../common/AppIcon.vue'
import { useRemoteData } from '../../composables/useRemoteData'
import { useLocalize } from '../../composables/useLocalize'
import { fetchDepartmentInfo } from '../../services/departmentApi'
import { departmentInfo as fallbackInfo } from '../../data/departmentFallback'

defineProps({
  footer: {
    type: Object,
    required: true,
  },
})

const { tr } = useLocalize()
const { data: info } = useRemoteData(fetchDepartmentInfo, fallbackInfo)

const contacts = computed(() => ({ ...fallbackInfo.contacts, ...(info.value?.contacts ?? {}) }))
const socials = computed(() =>
  Object.entries(contacts.value.socials ?? {})
    .filter(([, url]) => typeof url === 'string' && /^https?:\/\//.test(url))
    .map(([name, url]) => ({ name, url })),
)
</script>

<template>
  <footer class="bg-[#0B0D14] text-white pt-16 md:pt-24 pb-8 font-sans">
    <div class="mx-auto w-full max-w-7xl px-4 md:px-6 grid grid-cols-1 md:grid-cols-2 lg:grid-cols-[1.4fr_1fr_1fr_1.3fr] gap-12 lg:gap-12">
      <div class="flex flex-col">
        <RouterLink to="/" class="flex items-center gap-3 mb-6">
          <img src="/favicon.svg" alt="" class="w-11 h-11 rounded-xl bg-white/10 p-1.5" />
          <span class="text-lg font-extrabold tracking-wide">TATU</span>
        </RouterLink>
        <p class="text-[#A9AFBD] leading-relaxed mb-6">{{ footer.description }}</p>
        <RouterLink
          to="/contact"
          class="group inline-flex w-fit items-center gap-2 rounded-full bg-[#FF6A28] hover:bg-[#E55B20] px-5 py-2.5 text-sm font-bold transition-colors"
        >
          {{ footer.cta }}
          <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
        </RouterLink>

        <template v-if="socials.length">
          <h4 class="text-base font-semibold mt-8 mb-3">{{ footer.socialTitle }}</h4>
          <div class="flex gap-3">
            <a
              v-for="social in socials"
              :key="social.name"
              :href="social.url"
              target="_blank"
              rel="noopener noreferrer"
              :aria-label="social.name"
              class="w-[38px] h-[38px] rounded-full flex items-center justify-center border border-white/20 text-[#a1a1aa] hover:border-white hover:text-white transition-all"
            >
              <AppIcon :name="social.name === 'website' ? 'globe' : 'arrow-up-right'" class="w-4 h-4" />
            </a>
          </div>
        </template>
      </div>

      <div>
        <h3 class="text-lg font-semibold mb-5">{{ footer.quickLinksTitle }}</h3>
        <ul class="flex flex-col gap-3 text-[#E0E2E7] font-light">
          <li v-for="link in footer.quickLinks" :key="link.to">
            <RouterLink :to="link.to" class="hover:text-[#FF6A28] transition-colors">{{ link.label }}</RouterLink>
          </li>
        </ul>
      </div>

      <div>
        <h3 class="text-lg font-semibold mb-5">{{ footer.directionsTitle }}</h3>
        <ul class="flex flex-col gap-3 text-[#E0E2E7] font-light">
          <li v-for="link in footer.directionLinks" :key="link.to">
            <RouterLink :to="link.to" class="hover:text-[#FF6A28] transition-colors">{{ link.label }}</RouterLink>
          </li>
        </ul>
      </div>

      <div>
        <h3 class="text-lg font-semibold mb-5">{{ footer.contactTitle }}</h3>
        <ul class="flex flex-col gap-4 text-[#E0E2E7] font-light">
          <li class="flex gap-3">
            <AppIcon name="map-pin" class="w-5 h-5 shrink-0 text-[#FF6A28] mt-0.5" />
            <span>{{ tr(contacts.address) }}</span>
          </li>
          <li class="flex gap-3">
            <AppIcon name="phone" class="w-5 h-5 shrink-0 text-[#FF6A28] mt-0.5" />
            <a :href="`tel:${String(contacts.phone ?? '').replace(/[^\d+]/g, '')}`" class="hover:text-[#FF6A28] transition-colors">{{ [contacts.phone, contacts.phone_secondary].filter(Boolean).join(', ') }}</a>
          </li>
          <li class="flex gap-3">
            <AppIcon name="mail" class="w-5 h-5 shrink-0 text-[#FF6A28] mt-0.5" />
            <a :href="`mailto:${contacts.email}`" class="hover:text-[#FF6A28] transition-colors">{{ [contacts.email, contacts.email_secondary].filter(Boolean).join(', ') }}</a>
          </li>
          <li class="flex gap-3">
            <AppIcon name="clock" class="w-5 h-5 shrink-0 text-[#FF6A28] mt-0.5" />
            <span>{{ tr(contacts.working_hours) }}</span>
          </li>
        </ul>
      </div>
    </div>

    <div class="mx-auto w-full max-w-7xl px-4 md:px-6 mt-16 text-center border-t border-[#1C2028] pt-8 text-[15px] text-[#A9AFBD] font-light tracking-wide">
      {{ footer.copyright }}
    </div>
  </footer>
</template>
