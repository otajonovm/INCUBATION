<script setup>
import { reactive, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'
import FormField from './FormField.vue'
import FormAlert from './FormAlert.vue'
import { submitPartnerRequest } from '../../services/departmentApi'
import { cleanPayload, isValidEmail } from '../../utils/validation'

const props = defineProps({
  targetType: { type: String, default: 'general' },
  targetId: { type: String, default: null },
  targetLabel: { type: String, default: '' },
})

const emit = defineEmits(['submitted'])
const { t } = useI18n()

const emptyForm = () => ({ full_name: '', organization: '', phone: '', email: '', message: '' })
const form = reactive(emptyForm())
const sending = ref(false)
const errorMessage = ref('')
const successMessage = ref('')

const validate = (payload) => {
  if (!payload.full_name || !payload.message) return t('forms.required')
  if (!payload.phone && !payload.email) return t('forms.contactRequired')
  if (payload.email && !isValidEmail(payload.email)) return t('forms.invalidEmail')
  return ''
}

const submit = async () => {
  errorMessage.value = ''
  successMessage.value = ''
  const payload = cleanPayload(form)
  errorMessage.value = validate(payload)
  if (errorMessage.value) return

  sending.value = true
  try {
    await submitPartnerRequest({
      ...payload,
      target_type: props.targetType,
      target_id: props.targetId,
      target_label: props.targetLabel,
    })
    successMessage.value = t('partnerRequest.success')
    Object.assign(form, emptyForm())
    emit('submitted')
  } catch (error) {
    console.error(error)
    errorMessage.value = t('forms.submitError')
  } finally {
    sending.value = false
  }
}
</script>

<template>
  <form class="flex flex-col gap-5" novalidate @submit.prevent="submit">
    <div v-if="targetLabel" class="flex items-center gap-3 rounded-2xl bg-[#2c4deb]/5 border border-[#2c4deb]/15 px-4 py-3 text-sm">
      <AppIcon name="handshake" class="w-5 h-5 shrink-0 text-[#2c4deb]" />
      <span class="text-[#53627f]">{{ t(`partnerRequest.targets.${targetType}`) }}:</span>
      <strong class="text-[#1a2744]">{{ targetLabel }}</strong>
    </div>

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
      <div class="md:col-span-2">
        <FormField :label="t('forms.fields.message')" required>
          <textarea v-model="form.message" rows="5" maxlength="5000" class="form-input resize-y"></textarea>
        </FormField>
      </div>
    </div>

    <p class="m-0 text-xs text-[#8a99b5]">{{ t('forms.contactHint') }}</p>

    <button
      type="submit"
      :disabled="sending"
      class="w-fit inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#2c4deb] to-[#5e73ff] text-white px-8 py-3.5 font-bold shadow-[0_10px_30px_rgba(94,115,255,0.3)] hover:-translate-y-0.5 disabled:opacity-60 disabled:cursor-not-allowed transition-all"
    >
      {{ sending ? t('forms.sending') : t('forms.submit') }}
      <AppIcon name="arrow-right" :stroke-width="2.5" class="w-4 h-4" />
    </button>
  </form>
</template>
