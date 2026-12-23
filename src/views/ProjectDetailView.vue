<script setup>
import { computed, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import TagList from '../components/catalog/TagList.vue'
import ProjectBadges from '../components/catalog/ProjectBadges.vue'
import PersonAvatar from '../components/catalog/PersonAvatar.vue'
import EmptyState from '../components/catalog/EmptyState.vue'
import LoadingBlock from '../components/catalog/LoadingBlock.vue'
import PartnerRequestModal from '../components/forms/PartnerRequestModal.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchProject } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'
import { storageImageUrl } from '../utils/media'
import { itemKey } from '../utils/catalog'

const props = defineProps({
  id: { type: String, required: true },
})

const { t } = useI18n()
const { tr, trList } = useLocalize()
const { data: project, loading } = useRemoteData(() => fetchProject(props.id), localCatalog.project(props.id))

const partnerModalOpen = ref(false)
const results = computed(() => trList(project.value?.results))
</script>

<template>
  <PageLayout
    :title="project ? tr(project.title) : t('projectsPage.title')"
    :eyebrow="t('projectsPage.title')"
    eyebrow-to="/projects"
    :image="project?.image_url ? storageImageUrl(project.image_url) : ''"
  >
    <LoadingBlock v-if="!project && loading" />
    <EmptyState v-else-if="!project" :message="t('catalog.notFound')" :action-label="t('projectsPage.backToList')" action-to="/projects" />

    <div v-else class="grid grid-cols-1 lg:grid-cols-[1fr_360px] gap-10 items-start">
      <div class="flex flex-col gap-10 min-w-0">
        <div class="rounded-[28px] bg-white/80 backdrop-blur-md border border-white p-7 md:p-10 shadow-[0_15px_40px_rgba(26,39,68,0.06)]">
          <ProjectBadges :project="project" class="mb-6" />
          <p class="m-0 text-lg text-[#53627f] leading-relaxed whitespace-pre-line">{{ tr(project.description) }}</p>
          <TagList :tags="project.tags ?? []" class="mt-6" />
        </div>

        <section v-if="results.length">
          <h2 class="m-0 mb-5 text-xl font-extrabold text-[#1a2744]">{{ t('projectDetail.results') }}</h2>
          <ul class="m-0 p-0 list-none flex flex-col gap-3">
            <li
              v-for="result in results"
              :key="result"
              class="flex items-start gap-3 rounded-2xl bg-white/80 backdrop-blur-md border border-white px-5 py-4 font-semibold text-[#1a2744] shadow-[0_10px_30px_rgba(26,39,68,0.05)]"
            >
              <AppIcon name="target" class="w-5 h-5 mt-0.5 shrink-0 text-emerald-500" />
              {{ result }}
            </li>
          </ul>
        </section>
      </div>

      <aside class="lg:sticky lg:top-28 flex flex-col gap-5">
        <RouterLink
          v-if="project.lead"
          :to="`/professors/${itemKey(project.lead)}`"
          class="group rounded-[28px] bg-white/80 backdrop-blur-md border border-white p-6 no-underline shadow-[0_15px_40px_rgba(26,39,68,0.06)] hover:shadow-[0_20px_45px_rgba(44,77,235,0.12)] transition-shadow"
        >
          <p class="m-0 mb-4 text-xs font-bold uppercase tracking-wider text-[#8a99b5]">{{ t('projectDetail.lead') }}</p>
          <div class="flex items-center gap-4">
            <PersonAvatar :name="project.lead.full_name" :photo="project.lead.photo_url" class="w-14 h-14" />
            <p class="m-0 font-bold text-[#1a2744] group-hover:text-[#2c4deb] transition-colors">{{ project.lead.full_name }}</p>
          </div>
        </RouterLink>

        <RouterLink
          v-if="project.lab"
          :to="`/labs/${itemKey(project.lab)}`"
          class="group rounded-[28px] bg-white/80 backdrop-blur-md border border-white p-6 no-underline shadow-[0_15px_40px_rgba(26,39,68,0.06)] hover:shadow-[0_20px_45px_rgba(44,77,235,0.12)] transition-shadow"
        >
          <p class="m-0 mb-4 text-xs font-bold uppercase tracking-wider text-[#8a99b5]">{{ t('catalog.lab') }}</p>
          <div class="flex items-center gap-4">
            <span class="shrink-0 w-14 h-14 rounded-2xl bg-[#ff6224]/10 text-[#ff6224] flex items-center justify-center">
              <AppIcon name="flask" class="w-6 h-6" />
            </span>
            <p class="m-0 font-bold text-[#1a2744] group-hover:text-[#2c4deb] transition-colors">{{ tr(project.lab.name) }}</p>
          </div>
        </RouterLink>

        <div class="rounded-[28px] bg-[#070511] text-white p-6 shadow-[0_15px_40px_rgba(7,5,17,0.25)]">
          <p class="m-0 mb-5 text-white/75 leading-relaxed">{{ t('projectDetail.partnershipText') }}</p>
          <button
            type="button"
            class="w-full inline-flex items-center justify-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] px-6 py-3.5 font-bold shadow-[0_10px_30px_rgba(255,98,36,0.35)] hover:-translate-y-0.5 transition-all"
            @click="partnerModalOpen = true"
          >
            <AppIcon name="handshake" class="w-5 h-5" />
            {{ t('partnerRequest.button') }}
          </button>
        </div>
      </aside>
    </div>

    <PartnerRequestModal
      v-if="project"
      v-model:open="partnerModalOpen"
      target-type="project"
      :target-id="project.id"
      :target-label="tr(project.title)"
    />
  </PageLayout>
</template>
