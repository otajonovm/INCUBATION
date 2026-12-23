<script setup>
import { useI18n } from 'vue-i18n'
import SectionHeading from '../common/SectionHeading.vue'
import ProjectCard from '../catalog/ProjectCard.vue'
import ConferenceCard from '../catalog/ConferenceCard.vue'
import { useRemoteData } from '../../composables/useRemoteData'
import { useLocalize } from '../../composables/useLocalize'
import { fetchLabs, fetchProjects, fetchUpcomingConferences } from '../../services/departmentApi'
import { localCatalog } from '../../data/catalogFallback'
import { storageImageUrl, handleImageError } from '../../utils/media'

const { t } = useI18n()
const { tr } = useLocalize()

const { data: projects } = useRemoteData(() => fetchProjects(3), localCatalog.projects().slice(0, 3))
const { data: labs } = useRemoteData(() => fetchLabs(4), localCatalog.labs().slice(0, 4))
const { data: conferences } = useRemoteData(
  () => fetchUpcomingConferences(3),
  localCatalog.conferences().filter((conference) => conference.status === 'upcoming').slice(0, 3),
)
</script>

<template>
  <section id="highlights" class="relative py-24 md:py-32 bg-white overflow-hidden">
    <div class="pointer-events-none absolute top-0 right-0 w-[600px] h-[600px] bg-[#2c4deb]/5 rounded-full blur-3xl translate-x-1/2 -translate-y-1/2"></div>

    <div class="mx-auto w-full max-w-7xl px-4 md:px-6 relative z-10">
      <SectionHeading
        :badge="t('homePage.highlights.projectsBadge')"
        :title="t('homePage.highlights.projectsTitle')"
        link-to="/projects"
        :link-label="t('homePage.highlights.viewAllProjects')"
      />

      <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-24">
        <ProjectCard
          v-for="(project, index) in projects"
          :key="project.id"
          v-motion
          :project="project"
          :initial="{ opacity: 0, y: 40 }"
          :visible="{ opacity: 1, y: 0, transition: { duration: 700, delay: index * 120 } }"
        />
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-[1.6fr_1fr] gap-10 lg:gap-12">
        <div>
          <SectionHeading
            :badge="t('homePage.highlights.labsBadge')"
            :title="t('homePage.highlights.labsTitle')"
            link-to="/labs"
            :link-label="t('homePage.highlights.viewAllLabs')"
          />
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-5">
            <RouterLink
              v-for="lab in labs"
              :key="lab.id"
              :to="`/labs/${lab.slug ?? lab.id}`"
              class="group relative block h-[220px] rounded-[24px] overflow-hidden border-4 border-white shadow-[0_15px_30px_rgba(0,0,0,0.08)] no-underline"
            >
              <img
                :src="storageImageUrl(lab.image_url)"
                :alt="tr(lab.name)"
                loading="lazy"
                class="absolute inset-0 w-full h-full object-cover group-hover:scale-105 transition-transform duration-700"
                @error="handleImageError"
              />
              <div class="absolute inset-0 bg-linear-to-t from-[#070511]/90 via-[#070511]/40 to-transparent"></div>
              <div class="absolute inset-x-0 bottom-0 p-5 text-white">
                <span
                  v-if="lab.open_for_partnership"
                  class="inline-flex items-center gap-1.5 mb-2 px-2.5 py-1 rounded-full bg-white/15 backdrop-blur-md text-[11px] font-bold uppercase tracking-wide"
                >
                  <span class="w-1.5 h-1.5 rounded-full bg-emerald-400"></span>
                  {{ t('homePage.highlights.openForPartnership') }}
                </span>
                <h3 class="m-0 text-lg font-bold leading-snug">{{ tr(lab.name) }}</h3>
                <p class="m-0 mt-1 text-sm text-white/75 line-clamp-2">{{ tr(lab.description) }}</p>
              </div>
            </RouterLink>
          </div>
        </div>

        <div>
          <SectionHeading
            :badge="t('homePage.highlights.conferencesBadge')"
            :title="t('homePage.highlights.conferencesTitle')"
            link-to="/conferences"
            :link-label="t('homePage.highlights.viewAllConferences')"
          />
          <div class="flex flex-col gap-4">
            <ConferenceCard v-for="conference in conferences" :key="conference.id" :conference="conference" />
            <p v-if="!conferences.length" class="text-[#53627f]">{{ t('homePage.highlights.noConferences') }}</p>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>
