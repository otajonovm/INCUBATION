<script setup>
import { computed, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import TagList from '../components/catalog/TagList.vue'
import PersonAvatar from '../components/catalog/PersonAvatar.vue'
import ProjectCard from '../components/catalog/ProjectCard.vue'
import EmptyState from '../components/catalog/EmptyState.vue'
import LoadingBlock from '../components/catalog/LoadingBlock.vue'
import PartnerRequestModal from '../components/forms/PartnerRequestModal.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchProfessor } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'
import { itemKey } from '../utils/catalog'

const props = defineProps({
  id: { type: String, required: true },
})

const { t } = useI18n()
const { tr, trList } = useLocalize()
const { data: professor, loading } = useRemoteData(() => fetchProfessor(props.id), localCatalog.professor(props.id))

const partnerModalOpen = ref(false)
const interests = computed(() => trList(professor.value?.research_interests))
const subtitle = computed(() =>
  professor.value ? [tr(professor.value.position), tr(professor.value.academic_degree)].filter(Boolean).join(' • ') : '',
)
</script>

<template>
  <PageLayout
    :title="professor ? professor.full_name : t('professorsPage.title')"
    :subtitle="subtitle"
    :eyebrow="t('professorsPage.title')"
    eyebrow-to="/professors"
  >
    <LoadingBlock v-if="!professor && loading" />
    <EmptyState
      v-else-if="!professor"
      :message="t('catalog.notFound')"
      :action-label="t('professorsPage.backToList')"
      action-to="/professors"
    />

    <div v-else class="grid grid-cols-1 lg:grid-cols-[360px_1fr] gap-10 items-start">
      <aside class="lg:sticky lg:top-28 flex flex-col gap-5">
        <div class="rounded-[28px] bg-white/80 backdrop-blur-md border border-white p-7 text-center shadow-[0_15px_40px_rgba(26,39,68,0.06)]">
          <PersonAvatar :name="professor.full_name" :photo="professor.photo_url" class="mx-auto mb-5 w-32 h-32 text-3xl" />
          <h2 class="m-0 text-xl font-extrabold text-[#1a2744]">{{ professor.full_name }}</h2>
          <p class="m-0 mt-2 text-[#53627f]">{{ tr(professor.position) }}</p>

          <div class="mt-6 flex flex-col gap-3 text-left text-sm font-semibold">
            <RouterLink
              v-if="professor.lab"
              :to="`/labs/${itemKey(professor.lab)}`"
              class="flex items-center gap-3 rounded-2xl bg-[#f8f9fc] px-4 py-3 text-[#1a2744] hover:text-[#2c4deb] transition-colors"
            >
              <AppIcon name="flask" class="w-5 h-5 shrink-0 text-[#ff6224]" />
              {{ tr(professor.lab.name) }}
            </RouterLink>
            <a v-if="professor.email" :href="`mailto:${professor.email}`" class="flex items-center gap-3 rounded-2xl bg-[#f8f9fc] px-4 py-3 text-[#1a2744] hover:text-[#2c4deb] transition-colors break-all">
              <AppIcon name="mail" class="w-5 h-5 shrink-0 text-[#5e73ff]" />
              {{ professor.email }}
            </a>
            <a v-if="professor.phone" :href="`tel:${professor.phone.replace(/\s+/g, '')}`" class="flex items-center gap-3 rounded-2xl bg-[#f8f9fc] px-4 py-3 text-[#1a2744] hover:text-[#2c4deb] transition-colors">
              <AppIcon name="phone" class="w-5 h-5 shrink-0 text-[#5e73ff]" />
              {{ professor.phone }}
            </a>
          </div>

          <button
            type="button"
            class="mt-6 w-full inline-flex items-center justify-center gap-2 rounded-full bg-linear-to-r from-[#2c4deb] to-[#5e73ff] text-white px-6 py-3.5 font-bold shadow-[0_10px_30px_rgba(94,115,255,0.3)] hover:-translate-y-0.5 transition-all"
            @click="partnerModalOpen = true"
          >
            <AppIcon name="handshake" class="w-5 h-5" />
            {{ t('professorDetail.contactExpert') }}
          </button>
        </div>
      </aside>

      <div class="flex flex-col gap-12 min-w-0">
        <section v-if="professor.bio">
          <h2 class="m-0 mb-4 text-xl font-extrabold text-[#1a2744]">{{ t('professorDetail.bio') }}</h2>
          <p class="m-0 text-lg text-[#53627f] leading-relaxed">{{ tr(professor.bio) }}</p>
        </section>

        <section v-if="interests.length || professor.tags?.length">
          <h2 class="m-0 mb-5 text-xl font-extrabold text-[#1a2744]">{{ t('professorDetail.interests') }}</h2>
          <ul v-if="interests.length" class="m-0 mb-5 p-0 list-none grid grid-cols-1 sm:grid-cols-2 gap-3">
            <li
              v-for="interest in interests"
              :key="interest"
              class="flex items-center gap-3 rounded-2xl bg-white/80 backdrop-blur-md border border-white px-5 py-4 font-semibold text-[#1a2744] shadow-[0_10px_30px_rgba(26,39,68,0.05)]"
            >
              <AppIcon name="sparkles" class="w-5 h-5 shrink-0 text-[#ff6224]" />
              {{ interest }}
            </li>
          </ul>
          <TagList :tags="professor.tags ?? []" />
        </section>

        <section>
          <h2 class="m-0 mb-5 text-xl font-extrabold text-[#1a2744]">{{ t('professorDetail.projects') }}</h2>
          <div v-if="professor.projects?.length" class="grid grid-cols-1 md:grid-cols-2 gap-5">
            <ProjectCard v-for="project in professor.projects" :key="project.id" :project="project" />
          </div>
          <p v-else class="m-0 text-[#53627f]">{{ t('professorDetail.noProjects') }}</p>
        </section>
      </div>
    </div>

    <PartnerRequestModal
      v-if="professor"
      v-model:open="partnerModalOpen"
      target-type="professor"
      :target-id="professor.id"
      :target-label="professor.full_name"
    />
  </PageLayout>
</template>
