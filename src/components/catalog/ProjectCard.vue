<script setup>
import AppIcon from '../common/AppIcon.vue'
import ProjectBadges from './ProjectBadges.vue'
import { useLocalize } from '../../composables/useLocalize'

defineProps({
  project: { type: Object, required: true },
  showLab: { type: Boolean, default: true },
})

const { tr } = useLocalize()
</script>

<template>
  <RouterLink
    :to="`/projects/${project.slug ?? project.id}`"
    class="group flex flex-col h-full rounded-[28px] border border-gray-100 bg-[#f8f9fc] p-7 no-underline transition-all duration-500 hover:-translate-y-2 hover:bg-white hover:shadow-[0_25px_50px_rgba(44,77,235,0.10)]"
  >
    <ProjectBadges :project="project" class="mb-5" />
    <h3 class="m-0 mb-3 text-xl font-bold text-[#1a2744] leading-snug group-hover:text-[#2c4deb] transition-colors">{{ tr(project.title) }}</h3>
    <p class="m-0 mb-6 text-[#53627f] leading-relaxed line-clamp-3">{{ tr(project.description) }}</p>
    <div class="mt-auto flex flex-col gap-2 text-sm font-semibold text-[#1a2744]">
      <p v-if="showLab && project.lab" class="m-0 flex items-center gap-2">
        <AppIcon name="flask" class="w-4 h-4 shrink-0 text-[#ff6224]" />
        {{ tr(project.lab.name) }}
      </p>
      <p v-if="project.lead" class="m-0 flex items-center gap-2 text-[#53627f]">
        <AppIcon name="users" class="w-4 h-4 shrink-0 text-[#5e73ff]" />
        {{ project.lead.full_name }}
      </p>
    </div>
  </RouterLink>
</template>
