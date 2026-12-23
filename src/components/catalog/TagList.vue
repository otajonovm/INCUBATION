<script setup>
import { useLocalize } from '../../composables/useLocalize'

defineProps({
  tags: { type: Array, default: () => [] },
  dark: { type: Boolean, default: false },
})

const { tr } = useLocalize()
</script>

<template>
  <ul v-if="tags.length" class="m-0 p-0 list-none flex flex-wrap gap-2">
    <li
      v-for="tag in tags"
      :key="tag.id"
      class="px-3 py-1 rounded-full text-xs font-semibold"
      :class="dark ? 'bg-white/10 text-white/85 border border-white/15' : 'bg-[#2c4deb]/8 text-[#2c4deb]'"
    >
      {{ tr(tag.name) }}
    </li>
  </ul>
</template>
