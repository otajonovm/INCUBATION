<script setup>
import { computed, ref } from 'vue'
import { useI18n } from 'vue-i18n'
import PageLayout from '../components/layout/PageLayout.vue'
import AppIcon from '../components/common/AppIcon.vue'
import TagList from '../components/catalog/TagList.vue'
import PersonAvatar from '../components/catalog/PersonAvatar.vue'
import ProfessorCard from '../components/catalog/ProfessorCard.vue'
import ProjectCard from '../components/catalog/ProjectCard.vue'
import EmptyState from '../components/catalog/EmptyState.vue'
import LoadingBlock from '../components/catalog/LoadingBlock.vue'
import PartnerRequestModal from '../components/forms/PartnerRequestModal.vue'
import { useRemoteData } from '../composables/useRemoteData'
import { useLocalize } from '../composables/useLocalize'
import { fetchLab } from '../services/departmentApi'
import { localCatalog } from '../data/catalogFallback'
import { storageImageUrl } from '../utils/media'
import { itemKey } from '../utils/catalog'

const props = defineProps({
  id: { type: String, required: true },
})

const { t } = useI18n()
const { tr, trList } = useLocalize()
const { data: lab, loading } = useRemoteData(() => fetchLab(props.id), localCatalog.lab(props.id))

const partnerModalOpen = ref(false)
const equipment = computed(() => trList(lab.value?.equipment))
const head = computed(() => lab.value?.professors?.find((professor) => professor.id === lab.value.head?.id) ?? lab.value?.head)
</script>

<template>
  <PageLayout
    :title="lab ? tr(lab.name) : t('labsPage.title')"
    :subtitle="lab ? tr(lab.description) : ''"
    :eyebrow="t('labsPage.title')"
    eyebrow-to="/labs"
    :image="lab?.image_url ? storageImageUrl(lab.image_url) : ''"
  >
    <LoadingBlock v-if="!lab && loading" />
    <EmptyState v-else-if="!lab" :message="t('catalog.notFound')" :action-label="t('labsPage.backToList')" action-to="/labs" />

    <div v-else class="grid grid-cols-1 lg:grid-cols-[1fr_360px] gap-10 items-start">
      <div class="flex flex-col gap-12 min-w-0">
        <section v-if="lab.tags?.length">
          <h2 class="m-0 mb-4 text-xl font-extrabold text-[#1a2744]">{{ t('catalog.directions') }}</h2>
          <TagList :tags="lab.tags" />
        </section>

        <section v-if="equipment.length">
          <h2 class="m-0 mb-5 text-xl font-extrabold text-[#1a2744]">{{ t('labDetail.equipment') }}</h2>
          <ul class="m-0 p-0 list-none grid grid-cols-1 sm:grid-cols-2 gap-3">
            <li
              v-for="item in equipment"
              :key="item"
              class="flex items-center gap-3 rounded-2xl bg-white/80 backdrop-blur-md border border-white px-5 py-4 font-semibold text-[#1a2744] shadow-[0_10px_30px_rgba(26,39,68,0.05)]"
            >
              <AppIcon name="cpu" class="w-5 h-5 shrink-0 text-[#ff6224]" />
              {{ item }}
            </li>
          </ul>
        </section>

        <section>
          <h2 class="m-0 mb-5 text-xl font-extrabold text-[#1a2744]">{{ t('labDetail.team') }}</h2>
          <div v-if="lab.professors?.length" class="grid grid-cols-1 md:grid-cols-2 gap-5">
            <ProfessorCard v-for="professor in lab.professors" :key="professor.id" :professor="professor" :show-lab="false" />
          </div>
          <p v-else class="m-0 text-[#53627f]">{{ t('labDetail.noTeam') }}</p>
        </section>

        <section>
          <h2 class="m-0 mb-5 text-xl font-extrabold text-[#1a2744]">{{ t('labDetail.projects') }}</h2>
          <div v-if="lab.projects?.length" class="grid grid-cols-1 md:grid-cols-2 gap-5">
            <ProjectCard v-for="project in lab.projects" :key="project.id" :project="project" :show-lab="false" />
          </div>
          <p v-else class="m-0 text-[#53627f]">{{ t('labDetail.noProjects') }}</p>
        </section>
      </div>

      <aside class="lg:sticky lg:top-28 flex flex-col gap-5">
        <div v-if="head" class="rounded-[28px] bg-white/80 backdrop-blur-md border border-white p-6 shadow-[0_15px_40px_rgba(26,39,68,0.06)]">
          <p class="m-0 mb-4 text-xs font-bold uppercase tracking-wider text-[#8a99b5]">{{ t('catalog.head') }}</p>
          <RouterLink :to="`/professors/${itemKey(head)}`" class="group flex items-center gap-4 no-underline">
            <PersonAvatar :name="head.full_name" :photo="head.photo_url" class="w-14 h-14" />
            <div class="min-w-0">
              <p class="m-0 font-bold text-[#1a2744] group-hover:text-[#2c4deb] transition-colors">{{ head.full_name }}</p>
              <p v-if="head.academic_degree" class="m-0 mt-1 text-sm text-[#53627f]">{{ tr(head.academic_degree) }}</p>
            </div>
          </RouterLink>
        </div>

        <div class="rounded-[28px] bg-[#070511] text-white p-6 shadow-[0_15px_40px_rgba(7,5,17,0.25)]">
          <span
            class="inline-flex items-center gap-2 mb-4 px-3 py-1 rounded-full text-xs font-bold uppercase tracking-wide"
            :class="lab.open_for_partnership ? 'bg-emerald-400/15 text-emerald-300' : 'bg-white/10 text-white/70'"
          >
            <span class="w-1.5 h-1.5 rounded-full" :class="lab.open_for_partnership ? 'bg-emerald-400' : 'bg-white/50'"></span>
            {{ lab.open_for_partnership ? t('homePage.highlights.openForPartnership') : t('labDetail.partnershipLimited') }}
          </span>
          <p class="m-0 mb-5 text-white/75 leading-relaxed">{{ t('labDetail.partnershipText') }}</p>
          <button
            type="button"
            class="w-full inline-flex items-center justify-center gap-2 rounded-full bg-linear-to-r from-[#ff6224] to-[#ff4200] px-6 py-3.5 font-bold shadow-[0_10px_30px_rgba(255,98,36,0.35)] hover:-translate-y-0.5 transition-all"
            @click="partnerModalOpen = true"
          >
            <AppIcon name="handshake" class="w-5 h-5" />
            {{ t('partnerRequest.button') }}
          </button>
          <a
            v-if="lab.contact_email"
            :href="`mailto:${lab.contact_email}`"
            class="mt-4 flex items-center justify-center gap-2 text-sm font-semibold text-white/70 hover:text-white transition-colors"
          >
            <AppIcon name="mail" class="w-4 h-4" />
            {{ lab.contact_email }}
          </a>
        </div>
      </aside>
    </div>

    <PartnerRequestModal v-if="lab" v-model:open="partnerModalOpen" target-type="lab" :target-id="lab.id" :target-label="tr(lab.name)" />
  </PageLayout>
</template>
