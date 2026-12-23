<script setup>
import { useI18n } from 'vue-i18n'
import BaseModal from './BaseModal.vue'
import PartnerRequestForm from './PartnerRequestForm.vue'

defineProps({
  targetType: { type: String, default: 'general' },
  targetId: { type: String, default: null },
  targetLabel: { type: String, default: '' },
})

const open = defineModel('open', { type: Boolean, default: false })
const { t } = useI18n()
</script>

<template>
  <BaseModal :open="open" :title="t('partnerRequest.title')" :subtitle="t('partnerRequest.subtitle')" @close="open = false">
    <PartnerRequestForm v-if="open" :target-type="targetType" :target-id="targetId" :target-label="targetLabel" />
  </BaseModal>
</template>
