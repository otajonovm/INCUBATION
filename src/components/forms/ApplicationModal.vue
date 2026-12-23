<script setup>
import { reactive, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'
import BaseModal from './BaseModal.vue'
import FormField from './FormField.vue'
import FileField from './FileField.vue'
import FormAlert from './FormAlert.vue'
import { submitApplication } from '../../services/departmentApi'
import { PRESENTATION_EXTENSIONS, cleanPayload, isValidEmail, validateFile } from '../../utils/validation'

const open = defineModel('open', { type: Boolean, default: false })
const { t } = useI18n()

const PROJECT_KINDS = ['startup', 'research', 'commercialization']
const ACCEPT = PRESENTATION_EXTENSIONS.map((extension) => `.${extension}`).join(',')

const emptyForm = () => ({
  full_name: '',
  organization: '',
  phone: '',
  email: '',
  project_title: '',
  project_kind: 'startup',
  project_description: '',
})
const form = reactive(emptyForm())
const file = ref(null)
const sending = ref(false)
const errorMessage = ref('')
const successMessage = ref('')

const validate = (payload) => {
  if (!payload.full_name || !payload.project_title) return t('forms.required')
  if (!payload.phone && !payload.email) return t('forms.contactRequired')
  if (payload.email && !isValidEmail(payload.email)) return t('forms.invalidEmail')
  const fileError = validateFile(file.value, PRESENTATION_EXTENSIONS)
  return fileError ? t(`forms.${fileError}`, { types: PRESENTATION_EXTENSIONS.join(', ') }) : ''
}

const submit = async () => {
  errorMessage.value = ''
  successMessage.value = ''
  const payload = cleanPayload(form)
  errorMessage.value = validate(payload)
  if (errorMessage.value) return

  sending.value = true
  try {
    await submitApplication(payload, file.value)
    successMessage.value = t('application.success')
    Object.assign(form, emptyForm())
    file.value = null
  } catch (error) {
    console.error(error)
    errorMessage.value = t('forms.submitError')
  } finally {
    sending.value = false
  }
}
</script>

<template>
  <BaseModal :open="open" :title="t('application.title')" :subtitle="t('application.subtitle')" @close="open = false">
    <form class="flex flex-col gap-5" novalidate @submit.prevent="submit">
      <FormAlert type="success" :message="successMessage" />
      <FormAlert :message="errorMessage" />

      <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
        <FormField :label="t('forms.fields.fullName')" required>
          <input v-model="form.full_name" type="text" maxlength="200" autocomplete="name" class="form-input" />
        </FormField>
        <FormField :label="t('forms.fields.organization')">
          <input v-model="form.organization" type="text" maxlength="300" autocomplete="organization" class="form-input" />
        </FormField>
        <FormField :label="t('forms.fields.phone')">
          <input v-model="form.phone" type="tel" maxlength="50" autocomplete="tel" class="form-input" />
        </FormField>
        <FormField :label="t('forms.fields.email')">
          <input v-model="form.email" type="email" maxlength="320" autocomplete="email" class="form-input" />
        </FormField>
        <FormField :label="t('application.projectTitle')" required>
          <input v-model="form.project_title" type="text" maxlength="300" class="form-input" />
        </FormField>
        <FormField :label="t('application.projectKind')">
          <select v-model="form.project_kind" class="form-input">
            <option v-for="kind in PROJECT_KINDS" :key="kind" :value="kind">{{ t(`projectKind.${kind}`) }}</option>
          </select>
        </FormField>
        <div class="md:col-span-2">
          <FormField :label="t('application.projectDescription')">
            <textarea v-model="form.project_description" rows="4" maxlength="10000" class="form-input resize-y"></textarea>
          </FormField>
        </div>
        <div class="md:col-span-2">
          <FileField
            v-model="file"
            :label="t('application.presentation')"
            :accept="ACCEPT"
            :hint="t('forms.fileHint', { types: PRESENTATION_EXTENSIONS.join(', ') })"
          />
        </div>
      </div>

      <p class="m-0 text-xs text-[#8a99b5]">{{ t('forms.contactHint') }}</p>

      <button
        type="submit"
        :disabled="sending"
        class="w-fit inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] text-white px-8 py-3.5 font-bold shadow-[0_10px_30px_rgba(255,98,36,0.3)] hover:-translate-y-0.5 disabled:opacity-60 disabled:cursor-not-allowed transition-all"
      >
        {{ sending ? t('forms.sending') : t('forms.submit') }}
        <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4" />
      </button>
    </form>
  </BaseModal>
</template>
