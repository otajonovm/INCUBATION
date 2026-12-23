<script setup>
import { ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useI18n } from 'vue-i18n'
import AppIcon from '../common/AppIcon.vue'

const props = defineProps({
  variant: { type: String, default: 'dark', validator: (value) => ['dark', 'light'].includes(value) },
  to: { type: String, default: '/search' },
  showChips: { type: Boolean, default: true },
})

const route = useRoute()
const router = useRouter()
const { t, tm } = useI18n()

const input = ref(null)
const query = ref('')

watch(
  () => (route.path === props.to && typeof route.query.q === 'string' ? route.query.q : ''),
  (value) => (query.value = value),
  { immediate: true },
)

const search = (value = query.value) => {
  const q = value.trim()
  if (!q) {
    input.value?.focus()
    return
  }
  query.value = q
  const keepFilters = route.path === props.to ? route.query : {}
  router.push({ path: props.to, query: { ...keepFilters, q } })
}
</script>

<template>
  <div class="w-full flex flex-col items-center">
    <form
      role="search"
      class="w-full rounded-[28px] border p-2 transition-all"
      :class="
        variant === 'dark'
          ? 'border-white/15 bg-white/10 backdrop-blur-xl shadow-[0_20px_60px_rgba(0,0,0,0.45)] focus-within:border-[#5e73ff]/70 focus-within:shadow-[0_20px_60px_rgba(94,115,255,0.35)]'
          : 'border-white bg-white/90 backdrop-blur-md shadow-[0_15px_40px_rgba(26,39,68,0.08)] focus-within:border-[#5e73ff]/50 focus-within:shadow-[0_20px_45px_rgba(94,115,255,0.18)]'
      "
      @submit.prevent="search()"
    >
      <div class="flex items-center gap-2">
        <AppIcon name="sparkles" class="w-6 h-6 ml-4 shrink-0" :class="variant === 'dark' ? 'text-[#ff8a4c]' : 'text-[#ff6224]'" />
        <input
          ref="input"
          v-model="query"
          type="search"
          maxlength="200"
          enterkeyhint="search"
          :placeholder="t('search.placeholder')"
          :aria-label="t('search.placeholder')"
          class="flex-1 min-w-0 bg-transparent border-none outline-none text-base md:text-lg py-4 px-2"
          :class="variant === 'dark' ? 'text-white placeholder:text-white/50' : 'text-[#1a2744] placeholder:text-[#8a99b5]'"
        />
        <button
          type="submit"
          class="inline-flex items-center gap-2 shrink-0 rounded-[20px] bg-linear-to-r from-[#2c4deb] to-[#5e73ff] text-white px-5 md:px-7 py-3.5 md:py-4 font-bold text-sm md:text-base shadow-[0_10px_30px_rgba(94,115,255,0.4)] hover:shadow-[0_15px_40px_rgba(94,115,255,0.6)] transition-all"
        >
          <AppIcon name="search" :stroke-width="2.5" class="w-5 h-5" />
          <span class="hidden sm:inline">{{ t('search.button') }}</span>
        </button>
      </div>
    </form>

    <div v-if="showChips" class="mt-5 flex flex-wrap items-center justify-center gap-2">
      <span class="text-sm mr-1" :class="variant === 'dark' ? 'text-white/55' : 'text-[#8a99b5]'">{{ t('search.chipsLabel') }}</span>
      <button
        v-for="chip in tm('search.chips')"
        :key="chip"
        type="button"
        class="rounded-full border px-3.5 py-1.5 text-sm transition-colors"
        :class="
          variant === 'dark'
            ? 'border-white/15 bg-white/5 text-white/80 hover:bg-white/15 hover:text-white'
            : 'border-gray-200 bg-white text-[#53627f] hover:border-[#5e73ff] hover:text-[#2c4deb]'
        "
        @click="search(chip)"
      >
        {{ chip }}
      </button>
    </div>
  </div>
</template>
