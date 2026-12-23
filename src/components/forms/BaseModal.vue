<script setup>
import { onBeforeUnmount, watch } from 'vue'
import { useI18n } from 'vue-i18n'

const props = defineProps({
  open: { type: Boolean, default: false },
  title: { type: String, required: true },
  subtitle: { type: String, default: '' },
})

const emit = defineEmits(['close'])
const { t } = useI18n()

const onKeydown = (event) => {
  if (event.key === 'Escape') emit('close')
}

watch(
  () => props.open,
  (open) => {
    document.body.style.overflow = open ? 'hidden' : ''
    if (open) window.addEventListener('keydown', onKeydown)
    else window.removeEventListener('keydown', onKeydown)
  },
  { immediate: true },
)

onBeforeUnmount(() => {
  document.body.style.overflow = ''
  window.removeEventListener('keydown', onKeydown)
})
</script>

<template>
  <Teleport to="body">
    <Transition
      enter-active-class="transition duration-300 ease-out"
      enter-from-class="opacity-0"
      leave-active-class="transition duration-200 ease-in"
      leave-to-class="opacity-0"
    >
      <div
        v-if="open"
        class="fixed inset-0 z-[100] flex items-center justify-center px-4 py-6 bg-[#070511]/70 backdrop-blur-sm"
        @click.self="emit('close')"
      >
        <div
          role="dialog"
          aria-modal="true"
          :aria-label="title"
          class="w-full max-w-[720px] max-h-full overflow-y-auto rounded-[28px] bg-white shadow-[0_30px_100px_rgba(0,0,0,0.35)]"
        >
          <div class="flex items-start justify-between gap-4 px-6 md:px-10 pt-6 md:pt-8">
            <div>
              <h2 class="m-0 text-2xl md:text-3xl font-extrabold text-[#1a2744] leading-tight">{{ title }}</h2>
              <p v-if="subtitle" class="m-0 mt-2 text-[#53627f]">{{ subtitle }}</p>
            </div>
            <button
              type="button"
              class="shrink-0 w-10 h-10 rounded-full bg-[#f3f4f6] text-[#1a2744] hover:bg-[#e5e7eb] transition-colors flex items-center justify-center"
              :aria-label="t('common.close')"
              @click="emit('close')"
            >
              ✕
            </button>
          </div>
          <div class="px-6 md:px-10 pt-6 pb-8 md:pb-10">
            <slot />
          </div>
        </div>
      </div>
    </Transition>
  </Teleport>
</template>
