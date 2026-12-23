<script setup>
import AppIcon from '../common/AppIcon.vue'
import PersonAvatar from './PersonAvatar.vue'
import TagList from './TagList.vue'
import { useLocalize } from '../../composables/useLocalize'

defineProps({
  professor: { type: Object, required: true },
  showLab: { type: Boolean, default: true },
})

const { tr } = useLocalize()
</script>

<template>
  <RouterLink
    :to="`/professors/${professor.slug ?? professor.id}`"
    class="group flex flex-col h-full rounded-[28px] bg-white/80 backdrop-blur-md border border-gray-100 p-7 no-underline shadow-[0_15px_40px_rgba(26,39,68,0.06)] transition-all duration-500 hover:-translate-y-2 hover:shadow-[0_25px_50px_rgba(44,77,235,0.12)]"
  >
    <div class="flex items-center gap-4 mb-5">
      <PersonAvatar :name="professor.full_name" :photo="professor.photo_url" class="w-16 h-16 text-lg" />
      <div class="min-w-0">
        <h3 class="m-0 text-lg font-bold text-[#1a2744] leading-snug group-hover:text-[#2c4deb] transition-colors">{{ professor.full_name }}</h3>
        <p class="m-0 mt-1 text-sm text-[#53627f]">{{ tr(professor.position) }}</p>
      </div>
    </div>
    <p v-if="professor.academic_degree" class="m-0 mb-4 text-sm font-semibold text-[#2c4deb]">{{ tr(professor.academic_degree) }}</p>
    <TagList :tags="professor.tags ?? []" class="mb-5" />
    <p v-if="showLab && professor.lab" class="mt-auto mb-0 flex items-center gap-2 text-sm font-semibold text-[#1a2744]">
      <AppIcon name="flask" class="w-4 h-4 shrink-0 text-[#ff6224]" />
      {{ tr(professor.lab.name) }}
    </p>
  </RouterLink>
</template>
