<template>
  <div :class="['relative inline-flex items-center justify-center select-none flex-shrink-0', sizeClasses[size] || sizeClasses.md]">
    <div
      :class="[
        'w-full h-full overflow-hidden transition-transform duration-300 group-hover:scale-105 shadow-sm',
        shape === 'rounded' ? 'rounded-2xl' : 'rounded-full',
        ring ? 'ring-2 ring-brand-500 ring-offset-2 ring-offset-white' : 'border border-brand-200'
      ]"
    >
      <img
        :src="avatarSrc"
        alt="JESS Copiloto Pedagógica"
        class="w-full h-full object-cover object-center"
        loading="eager"
      />
    </div>

    <span
      v-if="badge"
      class="absolute -top-0.5 -right-0.5 flex h-3.5 w-3.5 items-center justify-center rounded-full bg-emerald-500 ring-2 ring-white"
    >
      <span class="h-1.5 w-1.5 rounded-full bg-white animate-pulse"></span>
    </span>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import jessAvatarCircle from '../assets/jess-avatar-circle.png'
import jessBust from '../assets/jess-bust.png'

const props = defineProps({
  size: {
    type: String,
    default: 'md'
  },
  badge: {
    type: Boolean,
    default: false
  },
  ring: {
    type: Boolean,
    default: true
  },
  shape: {
    type: String,
    default: 'circle'
  },
  variant: {
    type: String,
    default: 'avatar'
  }
})

const sizeClasses = {
  xs: 'w-7 h-7',
  sm: 'w-10 h-10',
  md: 'w-12 h-12',
  lg: 'w-16 h-16',
  xl: 'w-24 h-24'
}

const avatarSrc = computed(() => {
  return props.variant === 'bust' ? jessBust : jessAvatarCircle
})
</script>
