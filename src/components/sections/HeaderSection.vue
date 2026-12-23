<script setup>
import { computed, ref, watch } from 'vue'
import { useRoute } from 'vue-router'
import { useI18n } from 'vue-i18n'
import { setLocale, SUPPORTED_LOCALES } from '../../i18n'
import AppIcon from '../common/AppIcon.vue'

defineProps({
  nav: {
    type: Object,
    required: true,
  },
})

const route = useRoute()
const { locale, t } = useI18n()

const isMobileMenuOpen = ref(false)
const openKey = ref(null)
const mobileOpenKey = ref(null)

const languageOptions = SUPPORTED_LOCALES
const activeLocaleLabel = computed(() => t(`language.${locale.value}`))

const isPathActive = (to) => (to === '/' ? route.path === '/' : route.path === to || route.path.startsWith(`${to}/`))
const isItemActive = (item) => (item.children ? item.children.some((child) => isPathActive(child.to)) : isPathActive(item.to))

const toggleDropdown = (key) => {
  openKey.value = openKey.value === key ? null : key
}

const closeDropdownOnFocusOut = (event, key) => {
  if (!event.currentTarget.contains(event.relatedTarget) && openKey.value === key) {
    openKey.value = null
  }
}

const toggleMobileGroup = (key) => {
  mobileOpenKey.value = mobileOpenKey.value === key ? null : key
}

watch(
  () => route.fullPath,
  () => {
    isMobileMenuOpen.value = false
    openKey.value = null
  },
)
</script>

<template>
  <header
    v-motion
    :initial="{ opacity: 0, y: -20 }"
    :enter="{ opacity: 1, y: 0, transition: { duration: 600, type: 'spring', stiffness: 100 } }"
    class="fixed top-0 left-0 right-0 z-50 transition-all duration-300"
    :class="isMobileMenuOpen ? 'bg-[#070511] h-screen' : 'bg-[#070511]/70 backdrop-blur-xl border-b border-white/10 shadow-[0_4px_30px_rgba(0,0,0,0.1)]'"
    @keydown.esc="openKey = null"
  >
    <div class="mx-auto w-full max-w-7xl px-4 md:px-6">
      <div class="flex h-[82px] items-center justify-between gap-4">
        <RouterLink to="/" class="flex items-center gap-3 shrink-0 min-w-0" :aria-label="nav.brand">
          <img src="/favicon.svg" alt="" class="w-10 h-10 rounded-xl bg-white/10 p-1.5" />
          <span class="flex flex-col leading-tight">
            <span class="text-white font-extrabold text-[15px] tracking-wide">{{ nav.brand }}</span>
            <span class="hidden sm:block text-white/55 text-[11px] font-medium max-w-[180px] truncate">{{ nav.brandSubtitle }}</span>
          </span>
        </RouterLink>

        <nav class="hidden lg:flex items-center gap-1 xl:gap-2 justify-center flex-1 min-w-0" :aria-label="t('nav.ariaLabel')">
          <template v-for="item in nav.links" :key="item.key">
            <RouterLink
              v-if="!item.children"
              :to="item.to"
              class="relative px-3 py-2 rounded-full text-[13px] xl:text-[14px] font-medium whitespace-nowrap transition-colors duration-300"
              :class="isItemActive(item) ? 'text-white bg-white/10' : 'text-white/75 hover:text-white'"
            >
              {{ item.label }}
            </RouterLink>

            <div
              v-else
              class="relative"
              @mouseenter="openKey = item.key"
              @mouseleave="openKey = null"
              @focusout="closeDropdownOnFocusOut($event, item.key)"
            >
              <button
                type="button"
                class="inline-flex items-center gap-1 px-3 py-2 rounded-full text-[13px] xl:text-[14px] font-medium whitespace-nowrap transition-colors duration-300"
                :class="isItemActive(item) || openKey === item.key ? 'text-white bg-white/10' : 'text-white/75 hover:text-white'"
                :aria-expanded="openKey === item.key"
                aria-haspopup="true"
                @click="toggleDropdown(item.key)"
              >
                {{ item.label }}
                <AppIcon name="chevron-down" class="w-3.5 h-3.5 transition-transform duration-200" :class="openKey === item.key ? 'rotate-180' : ''" />
              </button>

              <Transition
                enter-active-class="transition duration-200 ease-out"
                enter-from-class="opacity-0 translate-y-1"
                leave-active-class="transition duration-150 ease-in"
                leave-to-class="opacity-0 translate-y-1"
              >
                <div v-if="openKey === item.key" class="absolute left-1/2 -translate-x-1/2 top-full pt-3">
                  <ul class="min-w-[230px] rounded-2xl border border-white/15 bg-[#0d1020]/95 backdrop-blur-xl p-2 shadow-[0_20px_50px_rgba(0,0,0,0.45)]">
                    <li v-for="child in item.children" :key="child.key">
                      <RouterLink
                        :to="child.to"
                        class="flex items-center justify-between gap-3 px-4 py-2.5 rounded-xl text-[14px] font-medium transition-colors"
                        :class="isPathActive(child.to) ? 'bg-white text-[#070511]' : 'text-white/85 hover:bg-white/10 hover:text-white'"
                      >
                        {{ child.label }}
                        <AppIcon name="arrow-right" class="w-3.5 h-3.5 opacity-60" />
                      </RouterLink>
                    </li>
                  </ul>
                </div>
              </Transition>
            </div>
          </template>
        </nav>

        <div class="shrink-0 flex items-center gap-2 md:gap-3 z-50">
          <div class="relative hidden md:block group" :aria-label="t('language.switcherAria')">
            <button
              type="button"
              class="inline-flex items-center gap-1 rounded-full border border-white/15 bg-white/5 px-3 py-1.5 text-[12px] font-semibold text-white/90 hover:text-white transition-colors"
            >
              {{ activeLocaleLabel }}
              <AppIcon name="chevron-down" class="w-3 h-3" />
            </button>

            <div class="absolute right-0 top-full mt-2 min-w-[130px] rounded-xl border border-white/15 bg-[#0d1020]/95 p-1.5 shadow-xl opacity-0 invisible translate-y-1 group-hover:opacity-100 group-hover:visible group-hover:translate-y-0 group-focus-within:opacity-100 group-focus-within:visible group-focus-within:translate-y-0 transition-all duration-200">
              <button
                v-for="lang in languageOptions"
                :key="lang"
                type="button"
                @click="setLocale(lang)"
                class="w-full text-left px-3 py-2 rounded-lg text-[12px] font-medium transition-colors"
                :class="locale === lang ? 'bg-white text-[#070511]' : 'text-white/85 hover:bg-white/10 hover:text-white'"
              >
                {{ t(`language.${lang}`) }}
              </button>
            </div>
          </div>

          <RouterLink
            :to="nav.ctaTo"
            class="hidden sm:inline-flex group items-center gap-2 justify-center rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] text-white px-4 py-[9px] md:py-[10px] md:px-[20px] text-[12px] md:text-[13px] font-bold shadow-[0_8px_20px_rgba(255,98,36,0.3)] hover:shadow-[0_12px_25px_rgba(255,98,36,0.4)] hover:-translate-y-1 transition-all duration-300 whitespace-nowrap"
          >
            {{ nav.cta }}
            <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
          </RouterLink>

          <button
            @click="isMobileMenuOpen = !isMobileMenuOpen"
            class="lg:hidden flex flex-col justify-center items-center w-10 h-10 rounded-full border border-white/10 bg-white/5 active:bg-white/10 transition-colors"
            :aria-label="t('nav.toggleMenu')"
            :aria-expanded="isMobileMenuOpen"
          >
            <span class="w-5 h-[2px] bg-white transition-all duration-300 rounded" :class="isMobileMenuOpen ? 'rotate-45 translate-y-[6px]' : '-translate-y-1'"></span>
            <span class="w-5 h-[2px] bg-white transition-all duration-300 rounded" :class="isMobileMenuOpen ? 'opacity-0' : 'opacity-100 translate-y-0'"></span>
            <span class="w-5 h-[2px] bg-white transition-all duration-300 rounded" :class="isMobileMenuOpen ? '-rotate-45 -translate-y-[6px]' : 'translate-y-1'"></span>
          </button>
        </div>
      </div>

      <div
        v-if="isMobileMenuOpen"
        class="lg:hidden fixed inset-x-0 top-[82px] bottom-0 bg-[#070511] flex flex-col pt-8 pb-10 px-6 gap-2 z-40 overflow-y-auto"
      >
        <div class="flex items-center gap-2 mb-4 rounded-full border border-white/15 bg-white/5 p-1 w-fit" :aria-label="t('language.switcherAria')">
          <button
            v-for="lang in languageOptions"
            :key="`mobile-${lang}`"
            type="button"
            @click="setLocale(lang)"
            class="px-3 py-1.5 rounded-full text-xs font-semibold transition-colors"
            :class="locale === lang ? 'bg-white text-[#070511]' : 'text-white/80 hover:text-white'"
          >
            {{ t(`language.${lang}`) }}
          </button>
        </div>

        <template v-for="item in nav.links" :key="`mobile-${item.key}`">
          <RouterLink
            v-if="!item.children"
            :to="item.to"
            class="font-semibold text-[20px] py-4 border-b border-white/5"
            :class="isItemActive(item) ? 'text-white' : 'text-white/75 hover:text-white'"
          >
            {{ item.label }}
          </RouterLink>

          <div v-else class="border-b border-white/5">
            <button
              type="button"
              class="w-full flex items-center justify-between font-semibold text-[20px] py-4"
              :class="isItemActive(item) ? 'text-white' : 'text-white/75'"
              :aria-expanded="mobileOpenKey === item.key"
              @click="toggleMobileGroup(item.key)"
            >
              {{ item.label }}
              <AppIcon name="chevron-down" class="w-5 h-5 transition-transform" :class="mobileOpenKey === item.key ? 'rotate-180' : ''" />
            </button>
            <ul v-if="mobileOpenKey === item.key" class="pb-4 pl-3 flex flex-col gap-1">
              <li v-for="child in item.children" :key="`mobile-${child.key}`">
                <RouterLink
                  :to="child.to"
                  class="block py-2 text-[16px]"
                  :class="isPathActive(child.to) ? 'text-[#ff6224]' : 'text-white/70 hover:text-white'"
                >
                  {{ child.label }}
                </RouterLink>
              </li>
            </ul>
          </div>
        </template>

        <RouterLink
          :to="nav.ctaTo"
          class="sm:hidden group inline-flex items-center gap-2 justify-center rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] text-white px-6 py-4 text-[16px] font-bold shadow-[0_8px_20px_rgba(255,98,36,0.3)] mt-6"
        >
          {{ nav.cta }}
          <AppIcon name="arrow-right" :stroke-width="2.5" class="w-5 h-5" />
        </RouterLink>
      </div>
    </div>
  </header>
</template>
