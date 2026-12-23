<script setup>
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import ConferenceCard from '../components/catalog/ConferenceCard.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { fetchConferences } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'

const { t } = useI18n()
const { data: conferences } = useRemoteData(fetchConferences, localCatalog.conferences())

const upcoming = computed(() =>
  conferences.value.filter((conference) => conference.status === 'upcoming').sort((a, b) => a.starts_on.localeCompare(b.starts_on)),
)
const past = computed(() =>
  conferences.value.filter((conference) => conference.status === 'past').sort((a, b) => b.starts_on.localeCompare(a.starts_on)),
)
</script>

<template>
  <PageLayout :title="t('conferencesPage.title')" :subtitle="t('conferencesPage.subtitle')" :eyebrow="t('nav.activity')">
    <section class="mb-16">
      <h2 class="m-0 mb-6 text-2xl md:text-3xl font-extrabold text-[#1a2744]">{{ t('conferencesPage.upcoming') }}</h2>
      <div v-if="upcoming.length" class="grid grid-cols-1 lg:grid-cols-2 gap-5">
        <ConferenceCard v-for="conference in upcoming" :key="conference.id" :conference="conference" detailed />
      </div>
      <p v-else class="m-0 text-[#53627f]">{{ t('homePage.highlights.noConferences') }}</p>
    </section>

    <section>
      <h2 class="m-0 mb-6 text-2xl md:text-3xl font-extrabold text-[#1a2744]">{{ t('conferencesPage.past') }}</h2>
      <div v-if="past.length" class="grid grid-cols-1 lg:grid-cols-2 gap-5">
        <ConferenceCard v-for="conference in past" :key="conference.id" :conference="conference" detailed />
      </div>
      <p v-else class="m-0 text-[#53627f]">{{ t('conferencesPage.noPast') }}</p>
    </section>
  </PageLayout>
</template>
