<script setup>
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'
import TagList from './TagList.vue'
import { useLocalize } from '../../composables/useLocalize'
import { storageImageUrl, handleImageError } from '../../utils/media'

defineProps({
  lab: { type: Object, required: true },
})

const { t } = useI18n()
const { tr } = useLocalize()
</script>

<template>
  <RouterLink
    :to="`/labs/${lab.slug ?? lab.id}`"
    class="group flex flex-col h-full rounded-[28px] overflow-hidden bg-white border border-gray-100 no-underline shadow-[0_15px_40px_rgba(26,39,68,0.06)] transition-all duration-500 hover:-translate-y-2 hover:shadow-[0_25px_50px_rgba(44,77,235,0.12)]"
  >
    <div class="relative h-[200px] overflow-hidden">
      <img
        :src="storageImageUrl(lab.image_url)"
        :alt="tr(lab.name)"
        loading="lazy"
        class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700"
        @error="handleImageError"
      />
      <span
        v-if="lab.open_for_partnership"
        class="absolute top-4 left-4 inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/90 backdrop-blur-md text-[11px] font-bold uppercase tracking-wide text-[#1a2744]"
      >
        <span class="w-1.5 h-1.5 rounded-full bg-emerald-500"></span>
        {{ t('homePage.highlights.openForPartnership') }}
      </span>
    </div>
    <div class="flex flex-col flex-1 p-6">
      <h3 class="m-0 mb-2 text-xl font-bold text-[#1a2744] leading-snug group-hover:text-[#2c4deb] transition-colors">{{ tr(lab.name) }}</h3>
      <p class="m-0 mb-5 text-[#53627f] leading-relaxed line-clamp-3">{{ tr(lab.description) }}</p>
      <TagList :tags="lab.tags ?? []" class="mb-5" />
      <p v-if="lab.head" class="mt-auto mb-0 flex items-center gap-2 text-sm font-semibold text-[#1a2744]">
        <AppIcon name="users" class="w-4 h-4 shrink-0 text-[#ff6224]" />
        <span class="text-[#8a99b5] font-medium">{{ t('catalog.head') }}:</span>
        {{ lab.head.full_name }}
      </p>
    </div>
  </RouterLink>
</template>
