<script setup>
import { ref, reactive, onMounted, computed, watch } from 'vue'
import { useI18n } from 'vue-i18n'
import HeaderSection from '../components/sections/HeaderSection.vue'
import FooterSection from '../components/sections/FooterSection.vue'
import FormField from '../components/forms/FormField.vue'
import FileField from '../components/forms/FileField.vue'
import FormAlert from '../components/forms/FormAlert.vue'
import { supabase } from '../supabase'
import { useHomepageContent } from '../composables/useHomepageContent'
import { useLocalizedContent } from '../composables/useLocalizedContent'
import { submitArticle } from '../services/departmentApi'
import { DOCUMENT_EXTENSIONS, cleanPayload, isValidEmail, validateFile } from '../utils/validation'

const { t } = useI18n()
const { content } = useHomepageContent()
const { locale, getLocalizedValue } = useLocalizedContent()

const defaultJournals = [
  {
    title: 'Bulletin of TUIT: Management and Communication Technologies',
    image: 'https://picsum.photos/seed/tuit-journal-1/700/900',
    issueLabel: 'III',
    requirementsTitle: 'JURNAL NIZOMI VA TALABNOMASI',
    applicationText: 'JURNAL TALABNOMASI',
    applicationLink: '#'
  },
  {
    title: 'Muhammad al-Xorazmiy avlodlari',
    image: 'https://picsum.photos/seed/tuit-journal-2/700/900',
    issueLabel: 'III',
    requirementsTitle: 'JURNAL NIZOMI VA TALABNOMASI',
    applicationText: 'JURNAL TALABNOMASI',
    applicationLink: '#'
  },
  {
    title: 'TATU xabarlari',
    image: 'https://picsum.photos/seed/tuit-journal-3/700/900',
    issueLabel: 'III',
    requirementsTitle: 'JURNAL NIZOMI VA TALABNOMASI',
    applicationText: 'JURNAL TALABNOMASI',
    applicationLink: '#'
  }
]

const ACCEPT = DOCUMENT_EXTENSIONS.map((extension) => `.${extension}`).join(',')

const journals = ref([...defaultJournals])
const journalOptions = computed(() => journals.value.map(journal => journal.title).filter(Boolean))

const emptyArticleForm = () => ({
  full_name: '',
  organization: '',
  email: '',
  phone: '',
  journal: journalOptions.value[0] ?? '',
  article_title: '',
  abstract: '',
  keywords: '',
})
const articleForm = reactive(emptyArticleForm())
const articleFile = ref(null)
const sending = ref(false)
const errorMessage = ref('')
const successMessage = ref('')

const validateArticle = (payload) => {
  if (!payload.full_name || !payload.email || !payload.article_title || !articleFile.value) return t('journalsPage.requiredError')
  if (!isValidEmail(payload.email)) return t('forms.invalidEmail')
  const fileError = validateFile(articleFile.value, DOCUMENT_EXTENSIONS)
  return fileError ? t(`forms.${fileError}`, { types: DOCUMENT_EXTENSIONS.join(', ') }) : ''
}

const sendArticle = async () => {
  errorMessage.value = ''
  successMessage.value = ''
  const payload = cleanPayload(articleForm)
  errorMessage.value = validateArticle(payload)
  if (errorMessage.value) return

  sending.value = true
  try {
    const keywords = (payload.keywords ?? '').split(',').map((keyword) => keyword.trim()).filter(Boolean)
    await submitArticle({ ...payload, keywords }, articleFile.value)
    successMessage.value = t('journalsPage.success')
    Object.assign(articleForm, emptyArticleForm())
    articleFile.value = null
  } catch (error) {
    console.error(error)
    errorMessage.value = t('forms.submitError')
  } finally {
    sending.value = false
  }
}

const loadJournals = async () => {
  const localized = await getLocalizedValue(supabase, 'site_journals', defaultJournals)
  journals.value = Array.isArray(localized) && localized.length > 0 ? localized : [...defaultJournals]
  if (!journalOptions.value.includes(articleForm.journal)) {
    articleForm.journal = journalOptions.value[0] ?? ''
  }
}

onMounted(async () => {
  window.scrollTo(0, 0)
  await loadJournals()
})

watch(locale, async () => {
  await loadJournals()
})
</script>

<template>
  <div class="min-h-screen bg-[#ececef] text-[#1a2744] font-sans selection:bg-[#ff6224] selection:text-white flex flex-col">
    <HeaderSection :nav="content.nav" class="bg-[#070511]" />

    <main class="overflow-x-hidden flex-1 pb-24">
      <section class="relative pt-[120px] pb-16 md:pt-[160px] md:pb-24 lg:pt-[200px] lg:pb-[120px] overflow-hidden bg-[#070511]">
        <div class="absolute inset-0 z-0">
          <img src="https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=2000&q=80" alt="Background" class="w-full h-full object-cover opacity-20 transform scale-105" />
          <div class="absolute inset-0 bg-linear-to-b from-[#070511]/90 via-[#070511]/70 to-[#070511]"></div>
        </div>
        <div class="container relative z-10 mx-auto px-4 md:px-6">
          <div class="max-w-5xl text-left">
            <div class="text-[#ff6224] font-bold text-sm md:text-base tracking-wider uppercase mb-4 flex items-center gap-2">
              <RouterLink to="/" class="text-white/70 hover:text-white transition-colors">{{ t('common.home') }}</RouterLink>
              <span class="w-1 h-1 rounded-full bg-white/50"></span>
              <span>{{ t('journalsPage.title') }}</span>
            </div>
            <h1 class="text-4xl md:text-6xl lg:text-[72px] font-black text-white leading-tight mb-6">
              {{ t('journalsPage.title') }}
            </h1>
            <p class="text-lg md:text-2xl text-white/90 font-medium max-w-3xl leading-relaxed">
              {{ t('journalsPage.subtitle') }}
            </p>
          </div>
        </div>
      </section>

      <section class="mx-auto w-full max-w-[1200px] px-4 md:px-6 py-12 md:py-20">
        <h2 class="text-3xl md:text-4xl font-extrabold text-[#1a2744] mb-8 text-center">{{ t('journalsPage.title') }}</h2>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <article
            v-for="(journal, index) in journals"
            :key="index"
            class="bg-white border border-gray-200 rounded-xl overflow-hidden shadow-sm"
          >
            <div class="p-5">
              <div class="w-full h-[360px] bg-gray-100 rounded-lg overflow-hidden mb-5">
                <img
                  v-if="journal.image"
                  :src="journal.image"
                  :alt="journal.title"
                  class="w-full h-full object-cover"
                  @error="$event.target.src='https://placehold.co/800x1000/e5e7eb/475569?text=Topilmadi'"
                />
              </div>

              <h3 v-if="journal.issueLabel" class="text-[#10213d] text-[32px] font-bold leading-none tracking-tight mb-3">{{ journal.issueLabel }}</h3>
              <p class="text-[22px] leading-tight font-black tracking-tight text-[#10213d] mb-6 uppercase min-h-[56px]">
                {{ journal.requirementsTitle || t('journalsPage.requirementsTitle') }}
              </p>

              <p class="text-[#1a2744] font-medium text-[18px] leading-snug min-h-[56px] mb-6">
                {{ journal.title }}
              </p>
            </div>

            <div class="grid grid-cols-[1fr_52px] border-t border-gray-200">
              <a
                :href="journal.applicationLink || '#'"
                target="_blank"
                rel="noopener noreferrer"
                class="px-5 py-4 text-[15px] tracking-wide uppercase text-[#223a5f] font-medium hover:bg-gray-50 transition-colors"
              >
                {{ journal.applicationText || t('journalsPage.applicationText') }}
              </a>
              <a
                :href="journal.applicationLink || '#'"
                target="_blank"
                rel="noopener noreferrer"
                class="border-l border-gray-200 flex items-center justify-center text-[#223a5f] hover:bg-gray-50 transition-colors text-2xl"
                :aria-label="t('journalsPage.openJournal')"
              >
                →
              </a>
            </div>
          </article>
        </div>

        <div v-if="journals.length === 0" class="text-center py-10 text-gray-500 bg-white border border-gray-200 rounded-xl mt-6">
          {{ t('journalsPage.empty') }}
        </div>
      </section>

      <section class="mx-auto w-full max-w-[1200px] px-4 md:px-6 pb-16 md:pb-24">
        <div class="grid grid-cols-1 lg:grid-cols-[1.55fr_1fr] gap-6">
          <div class="bg-white rounded-2xl border border-gray-200 p-6 md:p-8 shadow-sm">
            <h3 class="text-4xl md:text-5xl font-black text-[#0f172a] mb-8">{{ t('journalsPage.articleTitle') }}</h3>

            <form class="flex flex-col gap-5" novalidate @submit.prevent="sendArticle">
              <FormAlert type="success" :message="successMessage" />
              <FormAlert :message="errorMessage" />

              <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                <FormField :label="t('journalsPage.fullName')" required>
                  <input v-model="articleForm.full_name" type="text" maxlength="200" autocomplete="name" class="form-input" />
                </FormField>
                <FormField :label="t('forms.fields.organization')">
                  <input v-model="articleForm.organization" type="text" maxlength="300" autocomplete="organization" class="form-input" />
                </FormField>
                <FormField :label="t('journalsPage.email')" required>
                  <input v-model="articleForm.email" type="email" maxlength="320" autocomplete="email" class="form-input" />
                </FormField>
                <FormField :label="t('journalsPage.phone')">
                  <input v-model="articleForm.phone" type="tel" maxlength="50" autocomplete="tel" class="form-input" />
                </FormField>
              </div>

              <FormField :label="t('journalsPage.journalType')">
                <select v-model="articleForm.journal" class="form-input">
                  <option v-for="journalTitle in journalOptions" :key="journalTitle" :value="journalTitle">{{ journalTitle }}</option>
                  <option v-if="journalOptions.length === 0" value="">{{ t('journalsPage.noJournal') }}</option>
                </select>
              </FormField>

              <FormField :label="t('journalsPage.articleName')" required>
                <input v-model="articleForm.article_title" type="text" maxlength="500" class="form-input" />
              </FormField>

              <FormField :label="t('journalsPage.abstract')">
                <textarea v-model="articleForm.abstract" rows="4" maxlength="5000" class="form-input resize-y"></textarea>
              </FormField>

              <FormField :label="t('journalsPage.keywords')">
                <input v-model="articleForm.keywords" type="text" maxlength="500" :placeholder="t('journalsPage.keywordsHint')" class="form-input" />
              </FormField>

              <FileField
                v-model="articleFile"
                :label="t('journalsPage.articleUpload')"
                :accept="ACCEPT"
                required
                :hint="t('forms.fileHint', { types: DOCUMENT_EXTENSIONS.join(', ') })"
              />

              <button
                type="submit"
                :disabled="sending"
                class="w-fit bg-[#0f766e] hover:bg-[#0d5f59] text-white px-8 py-3 rounded-lg font-semibold transition-colors disabled:opacity-60 disabled:cursor-not-allowed"
              >
                {{ sending ? t('forms.sending') : t('journalsPage.send') }}
              </button>
            </form>
          </div>

          <aside class="bg-white rounded-2xl border border-gray-200 p-6 md:p-8 shadow-sm">
            <h3 class="text-4xl md:text-5xl font-black text-[#0f172a] mb-4">{{ t('journalsPage.contactTitle') }}</h3>
            <p class="text-[#334155] mb-8 text-lg">{{ t('journalsPage.contactSubtitle') }}</p>

            <div class="space-y-6 text-[#0f172a]">
              <div>
                <p class="text-sm text-[#64748b] mb-2">{{ t('journalsPage.contactHours') }}</p>
                <p class="font-semibold">71 238 65 15</p>
                <p class="font-semibold">91 123 67 89</p>
              </div>

              <div>
                <p class="text-sm text-[#64748b] mb-2">{{ t('journalsPage.emailLabel') }}</p>
                <p class="font-semibold">info@tuit.uz</p>
              </div>

              <div>
                <p class="text-sm text-[#64748b] mb-2">{{ t('journalsPage.addressLabel') }}</p>
                <p class="font-semibold">Toshkent 100084, Amir Temur shox ko'chasi 108 uy</p>
              </div>
            </div>
          </aside>
        </div>
      </section>
    </main>

    <FooterSection :footer="content.footer" />
  </div>
</template>
