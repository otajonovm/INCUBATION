<script setup>
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchDepartmentInfo, fetchStaff } from '../services/departmentApi'
import { departmentInfo as fallbackInfo, staff as fallbackStaff } from '../data/departmentFallback'
import { storageImageUrl, handleImageError } from '../utils/media'

const { t } = useI18n()
const { tr } = useLocalize()
const { data: info } = useRemoteData(fetchDepartmentInfo, fallbackInfo)
const { data: staff } = useRemoteData(fetchStaff, fallbackStaff)

const head = computed(() => info.value.leadership?.[0] ?? null)
const deputies = computed(() => info.value.leadership?.slice(1) ?? [])

const units = computed(() => {
  const leaderNames = new Set((info.value.leadership ?? []).map((leader) => leader.full_name))
  const groups = new Map()
  for (const member of staff.value) {
    if (leaderNames.has(member.full_name)) continue
    const key = member.unit?.uz ?? ''
    if (!groups.has(key)) groups.set(key, { key, unit: member.unit, members: [] })
    groups.get(key).members.push(member)
  }
  return [...groups.values()]
})
</script>

<template>
  <PageLayout :title="t('structurePage.title')" :subtitle="t('structurePage.subtitle')" :eyebrow="t('nav.department')">
    <section class="flex flex-col items-center">
      <article
        v-if="head"
        class="relative w-full max-w-md rounded-[28px] bg-[#070511] text-white p-6 md:p-8 text-center shadow-[0_20px_40px_rgba(7,5,17,0.25)] overflow-hidden"
      >
        <div class="pointer-events-none absolute -right-16 -top-16 w-56 h-56 rounded-full bg-[radial-gradient(circle_at_center,rgba(255,98,36,0.45),transparent_60%)] blur-[30px]"></div>
        <div class="relative mx-auto w-20 h-20 rounded-full overflow-hidden border-4 border-white/20 bg-white/10 mb-4">
          <img v-if="head.photo_url" :src="storageImageUrl(head.photo_url)" :alt="head.full_name" class="w-full h-full object-cover" @error="handleImageError" />
          <div v-else class="w-full h-full flex items-center justify-center"><AppIcon name="users" class="w-9 h-9 text-white/70" /></div>
        </div>
        <p class="relative m-0 text-xs font-bold uppercase tracking-wider text-[#ff8a4c]">{{ tr(head.position) }}</p>
        <h2 class="relative m-0 mt-1 text-xl md:text-2xl font-extrabold">{{ head.full_name }}</h2>
      </article>

      <template v-if="deputies.length">
        <div class="w-px h-10 bg-[#2c4deb]/30"></div>
        <div class="flex flex-wrap justify-center gap-5">
          <article
            v-for="deputy in deputies"
            :key="deputy.full_name"
            class="w-full sm:w-[320px] rounded-[24px] bg-linear-to-br from-[#2c4deb] to-[#5e73ff] text-white p-5 text-center shadow-[0_15px_30px_rgba(44,77,235,0.25)]"
          >
            <p class="m-0 text-xs font-bold uppercase tracking-wider text-white/75">{{ tr(deputy.position) }}</p>
            <h3 class="m-0 mt-1 text-lg font-bold">{{ deputy.full_name }}</h3>
          </article>
        </div>
      </template>

      <template v-if="units.length">
        <div class="w-px h-10 bg-[#2c4deb]/30"></div>
        <div class="hidden md:block w-[calc(100%-12rem)] max-w-5xl h-px bg-[#2c4deb]/30"></div>

        <div class="w-full grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 md:pt-10">
          <article
            v-for="(group, index) in units"
            :key="group.key"
            v-motion
            :initial="{ opacity: 0, y: 30 }"
            :visible="{ opacity: 1, y: 0, transition: { duration: 600, delay: index * 100 } }"
            class="rounded-[28px] bg-white/80 backdrop-blur-md border border-white p-6 shadow-[0_15px_30px_rgba(0,0,0,0.04)]"
          >
            <div class="flex items-center gap-3 mb-5">
              <span class="w-11 h-11 rounded-xl bg-[#2c4deb]/10 text-[#2c4deb] flex items-center justify-center shrink-0">
                <AppIcon name="building" class="w-5 h-5" />
              </span>
              <h3 class="m-0 text-lg font-bold text-[#1a2744] leading-snug">{{ tr(group.unit) }}</h3>
            </div>
            <ul class="flex flex-col gap-3">
              <li v-for="member in group.members" :key="member.id" class="flex items-center gap-3 rounded-2xl bg-[#f8f9fc] p-3">
                <div class="w-11 h-11 rounded-full overflow-hidden shrink-0 bg-white border border-gray-100">
                  <img v-if="member.photo_url" :src="storageImageUrl(member.photo_url)" :alt="member.full_name" class="w-full h-full object-cover" @error="handleImageError" />
                  <div v-else class="w-full h-full flex items-center justify-center text-[#8a99b5]"><AppIcon name="users" class="w-5 h-5" /></div>
                </div>
                <div class="min-w-0">
                  <p class="m-0 font-semibold text-[#1a2744] truncate">{{ member.full_name }}</p>
                  <p class="m-0 text-sm text-[#53627f]">{{ tr(member.position) }}</p>
                  <a v-if="member.email" :href="`mailto:${member.email}`" class="text-xs text-[#2c4deb] hover:underline">{{ member.email }}</a>
                </div>
              </li>
            </ul>
          </article>
        </div>
      </template>
    </section>
  </PageLayout>
</template>
