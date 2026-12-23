<script setup>
import { useI18n } from 'vue-i18n'
import IconCard from '../common/IconCard.vue'
import SectionHeading from '../common/SectionHeading.vue'
import { useRemoteData } from '../../composables/useRemoteData'
import { useLocalize } from '../../composables/useLocalize'
import { fetchActivityAreas } from '../../services/departmentApi'
import { activityAreas as fallbackAreas } from '../../data/departmentFallback'

const { t } = useI18n()
const { tr } = useLocalize()
const { data: areas } = useRemoteData(fetchActivityAreas, fallbackAreas)
</script>

<template>
  <section id="areas" class="relative py-24 md:py-32 bg-[#f8f9fc] overflow-hidden">
    <div class="pointer-events-none absolute -top-40 -left-40 w-[500px] h-[500px] rounded-full bg-[#2c4deb]/5 blur-3xl"></div>
    <div class="mx-auto w-full max-w-7xl px-4 md:px-6 relative z-10">
      <SectionHeading
        :badge="t('homePage.areas.badge')"
        :title="t('homePage.areas.title')"
        :description="t('homePage.areas.description')"
        link-to="/areas"
        :link-label="t('homePage.areas.viewAll')"
      />

      <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
        <div
          v-for="(area, index) in areas.slice(0, 4)"
          :key="area.id"
          v-motion
          :initial="{ opacity: 0, y: 40 }"
          :visible="{ opacity: 1, y: 0, transition: { duration: 700, delay: index * 120, type: 'spring' } }"
        >
          <IconCard :icon="area.icon" :title="tr(area.title)" :description="tr(area.description)" :index="index" />
        </div>
      </div>
    </div>
  </section>
</template>
