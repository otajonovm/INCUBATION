<script setup>
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import PartnerRequestForm from '../components/forms/PartnerRequestForm.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchDepartmentInfo } from '../services/departmentApi'
import { departmentInfo as fallbackInfo } from '../data/departmentFallback'

const MAP_EMBED_URL = 'https://maps.google.com/maps?q=Tashkent%20University%20of%20Information%20Technologies&z=16&output=embed'

const { t } = useI18n()
const { tr } = useLocalize()
const { data: info } = useRemoteData(fetchDepartmentInfo, fallbackInfo)

const contacts = computed(() => ({ ...fallbackInfo.contacts, ...(info.value?.contacts ?? {}) }))

const telHref = (phone) => `tel:${String(phone ?? '').replace(/[^\d+]/g, '')}`
const phoneLabel = computed(() => [contacts.value.phone, contacts.value.phone_secondary].filter(Boolean).join(', '))
const emailLabel = computed(() => [contacts.value.email, contacts.value.email_secondary].filter(Boolean).join(', '))

const contactCards = computed(() => [
  { icon: 'map-pin', label: t('contactPage.address'), value: tr(contacts.value.address) },
  { icon: 'phone', label: t('contactPage.phone'), value: phoneLabel.value, href: telHref(contacts.value.phone) },
  { icon: 'mail', label: t('contactPage.email'), value: emailLabel.value, href: `mailto:${contacts.value.email}` },
  { icon: 'clock', label: t('contactPage.hours'), value: tr(contacts.value.working_hours) },
])
</script>

<template>
  <PageLayout :title="t('contactPage.title')" :subtitle="t('contactPage.subtitle')">
    <section class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5 mb-14">
      <article
        v-for="card in contactCards"
        :key="card.icon"
        class="rounded-[24px] bg-white/80 backdrop-blur-md border border-white p-6 shadow-[0_15px_30px_rgba(0,0,0,0.04)]"
      >
        <span class="w-12 h-12 rounded-2xl bg-linear-to-br from-[#2c4deb] to-[#5e73ff] text-white flex items-center justify-center mb-4 shadow-[0_10px_20px_rgba(94,115,255,0.3)]">
          <AppIcon :name="card.icon" class="w-6 h-6" />
        </span>
        <p class="m-0 text-sm font-semibold text-[#8a99b5] uppercase tracking-wide">{{ card.label }}</p>
        <a v-if="card.href" :href="card.href" class="block mt-1 font-bold text-[#1a2744] hover:text-[#2c4deb] break-words">{{ card.value }}</a>
        <p v-else class="m-0 mt-1 font-bold text-[#1a2744]">{{ card.value }}</p>
      </article>
    </section>

    <section class="grid grid-cols-1 lg:grid-cols-[1.1fr_1fr] gap-8">
      <div class="rounded-[28px] bg-white border border-gray-100 p-6 md:p-10 shadow-[0_15px_30px_rgba(0,0,0,0.04)]">
        <h2 class="m-0 text-2xl md:text-3xl font-extrabold text-[#1a2744]">{{ t('contactPage.formTitle') }}</h2>
        <p class="m-0 mt-2 mb-8 text-[#53627f]">{{ t('contactPage.formSubtitle') }}</p>
        <PartnerRequestForm />
      </div>

      <div class="rounded-[28px] overflow-hidden border-4 border-white shadow-[0_15px_30px_rgba(0,0,0,0.06)] min-h-[420px] bg-white">
        <iframe
          :src="MAP_EMBED_URL"
          :title="t('contactPage.mapTitle')"
          class="w-full h-full min-h-[420px]"
          loading="lazy"
          referrerpolicy="no-referrer-when-downgrade"
        ></iframe>
      </div>
    </section>
  </PageLayout>
</template>
