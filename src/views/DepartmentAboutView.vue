<script setup>
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchDepartmentInfo } from '../services/departmentApi'
import { departmentInfo as fallbackInfo } from '../data/departmentFallback'
import { storageImageUrl, handleImageError } from '../utils/media'
import { computed } from 'vue'

const { t } = useI18n()
const { tr } = useLocalize()
const { data: info } = useRemoteData(fetchDepartmentInfo, fallbackInfo)
const contacts = computed(() => ({ ...fallbackInfo.contacts, ...(info.value?.contacts ?? {}) }))
const patents = computed(() => (Array.isArray(contacts.value.patents) ? contacts.value.patents : fallbackInfo.contacts.patents))
const resources = computed(() => (Array.isArray(contacts.value.resources) ? contacts.value.resources : fallbackInfo.contacts.resources))
const notes = computed(() => ({ ...fallbackInfo.contacts.notes, ...(contacts.value.notes ?? {}) }))

const quickLinks = [
  { to: '/structure', icon: 'users', key: 'structure' },
  { to: '/areas', icon: 'target', key: 'areas' },
  { to: '/services', icon: 'briefcase', key: 'services' },
  { to: '/contact', icon: 'mail', key: 'contact' },
]
</script>

<template>
  <PageLayout :title="t('aboutDepartment.title')" :subtitle="tr(info.name)" :eyebrow="t('nav.department')">
    <section class="grid grid-cols-1 lg:grid-cols-[1.6fr_1fr] gap-10 lg:gap-14 mb-20">
      <div>
        <span class="inline-block px-4 py-1.5 rounded-full bg-[#2c4deb]/10 text-[#2c4deb] font-bold text-xs md:text-sm mb-5 tracking-wider uppercase">{{ t('aboutDepartment.aboutBadge') }}</span>
        <h2 class="m-0 mb-6 text-3xl md:text-4xl font-extrabold text-[#1a2744] leading-tight">{{ tr(info.name) }}</h2>
        <p class="m-0 text-[#53627f] text-base md:text-lg leading-relaxed whitespace-pre-line">{{ tr(info.about) }}</p>
      </div>

      <aside class="rounded-[28px] bg-white/80 backdrop-blur-md border border-white p-6 md:p-8 shadow-[0_15px_30px_rgba(0,0,0,0.04)] h-fit">
        <h3 class="m-0 mb-5 text-lg font-bold text-[#1a2744]">{{ t('aboutDepartment.quickLinksTitle') }}</h3>
        <ul class="flex flex-col gap-2">
          <li v-for="link in quickLinks" :key="link.to">
            <RouterLink :to="link.to" class="group flex items-center gap-4 rounded-2xl px-4 py-3 hover:bg-[#2c4deb]/5 transition-colors">
              <span class="w-10 h-10 rounded-xl bg-[#2c4deb]/10 text-[#2c4deb] flex items-center justify-center shrink-0">
                <AppIcon :name="link.icon" class="w-5 h-5" />
              </span>
              <span class="flex-1 font-semibold text-[#1a2744]">{{ t(`nav.items.${link.key}`) }}</span>
              <AppIcon name="arrow-right" class="w-4 h-4 text-[#8a99b5] group-hover:translate-x-1 group-hover:text-[#2c4deb] transition-all" />
            </RouterLink>
          </li>
        </ul>
      </aside>
    </section>

    <section class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-20">
      <article class="relative overflow-hidden rounded-[28px] bg-[#070511] text-white p-8 md:p-10">
        <div class="pointer-events-none absolute -right-16 -top-16 w-64 h-64 rounded-full bg-[radial-gradient(circle_at_center,rgba(255,98,36,0.45),transparent_60%)] blur-[30px]"></div>
        <AppIcon name="target" class="relative w-10 h-10 text-[#ff8a4c] mb-6" />
        <h3 class="relative m-0 mb-3 text-2xl font-bold">{{ t('aboutDepartment.mission') }}</h3>
        <p class="relative m-0 text-white/80 text-lg leading-relaxed">{{ tr(info.mission) }}</p>
      </article>
      <article class="relative overflow-hidden rounded-[28px] bg-linear-to-br from-[#2c4deb] to-[#5e73ff] text-white p-8 md:p-10">
        <div class="pointer-events-none absolute -right-16 -bottom-16 w-64 h-64 rounded-full bg-white/10 blur-[30px]"></div>
        <AppIcon name="eye" class="relative w-10 h-10 text-white mb-6" />
        <h3 class="relative m-0 mb-3 text-2xl font-bold">{{ t('aboutDepartment.vision') }}</h3>
        <p class="relative m-0 text-white/85 text-lg leading-relaxed">{{ tr(info.vision) }}</p>
      </article>
    </section>

    <section v-if="info.leadership?.length" class="mb-20">
      <h2 class="m-0 mb-8 text-3xl md:text-4xl font-extrabold text-[#1a2744]">{{ t('aboutDepartment.leadership') }}</h2>
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <article
          v-for="leader in info.leadership"
          :key="leader.full_name"
          class="flex flex-col sm:flex-row gap-6 rounded-[28px] bg-white border border-gray-100 p-6 md:p-8 shadow-[0_15px_30px_rgba(0,0,0,0.03)]"
        >
          <div class="w-24 h-24 md:w-28 md:h-28 rounded-full overflow-hidden shrink-0 border-4 border-white shadow-lg ring-2 ring-[#2c4deb]/10 bg-[#f0f0f1]">
            <img v-if="leader.photo_url" :src="storageImageUrl(leader.photo_url)" :alt="leader.full_name" class="w-full h-full object-cover" @error="handleImageError" />
            <div v-else class="w-full h-full flex items-center justify-center text-[#8a99b5]"><AppIcon name="users" class="w-10 h-10" /></div>
          </div>
          <div class="min-w-0">
            <p class="m-0 text-sm font-bold text-[#ff6224] uppercase tracking-wider">{{ tr(leader.position) }}</p>
            <h3 class="m-0 mt-1 mb-4 text-xl md:text-2xl font-extrabold text-[#1a2744]">{{ leader.full_name }}</h3>
            <ul class="flex flex-col gap-2 text-[#53627f] text-sm">
              <li v-if="leader.phone" class="flex items-center gap-2"><AppIcon name="phone" class="w-4 h-4 text-[#2c4deb]" /><a :href="`tel:${leader.phone.replace(/\s/g, '')}`" class="hover:text-[#2c4deb]">{{ leader.phone }}</a></li>
              <li v-if="leader.email" class="flex items-center gap-2"><AppIcon name="mail" class="w-4 h-4 text-[#2c4deb]" /><a :href="`mailto:${leader.email}`" class="hover:text-[#2c4deb]">{{ leader.email }}</a></li>
              <li v-if="leader.reception_hours" class="flex items-center gap-2"><AppIcon name="clock" class="w-4 h-4 text-[#2c4deb]" />{{ t('aboutDepartment.reception') }}: {{ tr(leader.reception_hours) }}</li>
            </ul>
          </div>
        </article>
      </div>
    </section>

    <section v-if="patents.length" class="mb-20">
      <h2 class="m-0 mb-3 text-3xl md:text-4xl font-extrabold text-[#1a2744]">{{ t('aboutDepartment.patentsTitle') }}</h2>
      <p class="m-0 mb-8 text-[#53627f] text-base md:text-lg">{{ t('aboutDepartment.patentsIntro') }}</p>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <article v-for="patent in patents" :key="patent.number" class="rounded-[28px] bg-white border border-gray-100 overflow-hidden shadow-[0_15px_30px_rgba(0,0,0,0.03)]">
          <a v-if="patent.image_url" :href="patent.image_url" target="_blank" rel="noopener noreferrer" class="block bg-[#f8f9fc]">
            <img :src="storageImageUrl(patent.image_url)" :alt="patent.number" class="w-full h-64 object-contain" @error="handleImageError" />
          </a>
          <div class="p-6">
            <p class="m-0 text-sm font-bold text-[#ff6224] uppercase tracking-wider">{{ patent.number }} · {{ tr(patent.kind) }}</p>
            <h3 class="m-0 mt-2 mb-3 text-lg font-extrabold text-[#1a2744] leading-snug">{{ tr(patent.title) }}</h3>
            <p class="m-0 text-sm text-[#53627f] leading-relaxed">{{ patent.authors }}</p>
            <p class="m-0 mt-3 text-sm font-semibold text-[#1a2744]">{{ t('aboutDepartment.registeredOn') }}: {{ patent.registered_on }}</p>
          </div>
        </article>
      </div>
    </section>

    <section class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-20">
      <article class="rounded-[28px] bg-white border border-gray-100 p-6 md:p-8 shadow-[0_15px_30px_rgba(0,0,0,0.03)]">
        <h3 class="m-0 mb-3 text-xl font-bold text-[#1a2744]">{{ t('aboutDepartment.incubationTitle') }}</h3>
        <p class="m-0 text-[#53627f] leading-relaxed">{{ tr(notes.incubation) }}</p>
      </article>
      <article class="rounded-[28px] bg-white border border-gray-100 p-6 md:p-8 shadow-[0_15px_30px_rgba(0,0,0,0.03)]">
        <h3 class="m-0 mb-3 text-xl font-bold text-[#1a2744]">{{ t('aboutDepartment.councilTitle') }}</h3>
        <p class="m-0 text-[#53627f] leading-relaxed">{{ tr(notes.council) }}</p>
      </article>
      <article class="rounded-[28px] bg-white border border-gray-100 p-6 md:p-8 shadow-[0_15px_30px_rgba(0,0,0,0.03)]">
        <h3 class="m-0 mb-3 text-xl font-bold text-[#1a2744]">{{ t('aboutDepartment.monitoringTitle') }}</h3>
        <p class="m-0 text-[#53627f] leading-relaxed">{{ tr(notes.monitoring) }}</p>
      </article>
    </section>

    <section v-if="resources.length">
      <h2 class="m-0 mb-8 text-3xl md:text-4xl font-extrabold text-[#1a2744]">{{ t('aboutDepartment.resourcesTitle') }}</h2>
      <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
        <a
          v-for="resource in resources"
          :key="resource.url"
          :href="resource.url"
          target="_blank"
          rel="noopener noreferrer"
          class="flex items-center justify-between gap-4 rounded-2xl bg-white border border-gray-100 px-5 py-4 font-semibold text-[#1a2744] hover:border-[#2c4deb]/30 hover:text-[#2c4deb] transition-colors"
        >
          <span>{{ tr(resource.label) }}</span>
          <AppIcon name="arrow-up-right" class="w-4 h-4 shrink-0" />
        </a>
      </div>
    </section>
  </PageLayout>
</template>
