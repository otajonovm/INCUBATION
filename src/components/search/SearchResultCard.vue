<script setup>
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'
import TagList from '../catalog/TagList.vue'
import PersonAvatar from '../catalog/PersonAvatar.vue'
import ProjectBadges from '../catalog/ProjectBadges.vue'
import { useLocalize } from '../../composables/useLocalize'
import { itemKey } from '../../utils/catalog'

const props = defineProps({
  type: { type: String, required: true, validator: (value) => ['lab', 'project', 'professor'].includes(value) },
  item: { type: Object, required: true },
})

const emit = defineEmits(['propose'])
const { t } = useI18n()
const { tr, trList } = useLocalize()

const ROUTES = { lab: '/labs', project: '/projects', professor: '/professors' }

const to = computed(() => `${ROUTES[props.type]}/${itemKey(props.item)}`)
const title = computed(() => {
  if (props.type === 'lab') return tr(props.item.name)
  if (props.type === 'project') return tr(props.item.title)
  return props.item.full_name
})
const description = computed(() => {
  if (props.type === 'professor') return trList(props.item.research_interests).join(' • ') || tr(props.item.position)
  return tr(props.item.description)
})
const isOpen = computed(() =>
  props.type === 'lab' ? Boolean(props.item.open_for_partnership) : Boolean(props.item.lab?.open_for_partnership),
)

const propose = () => emit('propose', { type: props.type, id: props.item.id, label: title.value })
</script>

<template>
  <article class="flex flex-col h-full rounded-[28px] bg-white/85 backdrop-blur-md border border-white p-6 shadow-[0_15px_40px_rgba(26,39,68,0.06)] transition-shadow duration-300 hover:shadow-[0_20px_45px_rgba(44,77,235,0.12)]">
    <ProjectBadges v-if="type === 'project'" :project="item" class="mb-4" />

    <div class="flex items-start gap-4 mb-3">
      <PersonAvatar v-if="type === 'professor'" :name="item.full_name" :photo="item.photo_url" class="w-14 h-14" />
      <span v-else-if="type === 'lab'" class="shrink-0 w-12 h-12 rounded-2xl bg-[#ff6224]/10 text-[#ff6224] flex items-center justify-center">
        <AppIcon name="flask" class="w-6 h-6" />
      </span>
      <div class="min-w-0">
        <RouterLink :to="to" class="text-lg font-bold text-[#1a2744] leading-snug hover:text-[#2c4deb] transition-colors">{{ title }}</RouterLink>
        <p v-if="type === 'professor' && item.academic_degree" class="m-0 mt-1 text-sm text-[#2c4deb] font-semibold">{{ tr(item.academic_degree) }}</p>
        <span v-if="isOpen" class="mt-2 inline-flex items-center gap-1.5 text-xs font-bold uppercase tracking-wide text-emerald-600">
          <span class="w-1.5 h-1.5 rounded-full bg-emerald-500"></span>
          {{ t('homePage.highlights.openForPartnership') }}
        </span>
      </div>
    </div>

    <p v-if="description" class="m-0 mb-4 text-[#53627f] leading-relaxed line-clamp-3">{{ description }}</p>

    <div class="flex flex-col gap-1.5 mb-4 text-sm font-semibold text-[#1a2744]">
      <p v-if="type === 'lab' && item.head" class="m-0 flex items-center gap-2">
        <AppIcon name="users" class="w-4 h-4 shrink-0 text-[#5e73ff]" />
        {{ item.head.full_name }}
      </p>
      <p v-if="type !== 'lab' && item.lab" class="m-0 flex items-center gap-2">
        <AppIcon name="flask" class="w-4 h-4 shrink-0 text-[#ff6224]" />
        {{ tr(item.lab.name) }}
      </p>
      <p v-if="type === 'project' && item.lead" class="m-0 flex items-center gap-2 text-[#53627f]">
        <AppIcon name="users" class="w-4 h-4 shrink-0 text-[#5e73ff]" />
        {{ item.lead.full_name }}
      </p>
    </div>

    <TagList :tags="item.tags ?? []" class="mb-5" />

    <div class="mt-auto flex flex-wrap items-center gap-3 pt-4 border-t border-gray-100">
      <button
        type="button"
        class="inline-flex items-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] text-white px-5 py-2.5 text-sm font-bold shadow-[0_8px_20px_rgba(255,98,36,0.3)] hover:-translate-y-0.5 transition-all"
        @click="propose"
      >
        <AppIcon name="handshake" class="w-4 h-4" />
        {{ t('partnerRequest.button') }}
      </button>
      <RouterLink :to="to" class="inline-flex items-center gap-1 text-sm font-bold text-[#2c4deb] hover:text-[#ff6224] transition-colors">
        {{ t('searchResults.details') }}
        <AppIcon name="arrow-right" :stroke-width="2.5" class="w-3.5 h-3.5" />
      </RouterLink>
    </div>
  </article>
</template>
