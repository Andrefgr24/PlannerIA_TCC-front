<template>
  <div :class="['flex items-center select-none transition-all', containerClass]">
    <!-- Icon / Symbol -->
    <div
      :class="[
        'relative flex-shrink-0 transition-transform duration-300',
        iconContainerClass,
        interactive ? 'group-hover:scale-105' : ''
      ]"
    >
      <img
        :src="iconSrc"
        alt="Bússola Logo"
        :class="['object-contain drop-shadow-sm', iconImgClass]"
        loading="eager"
      />
      <span
        v-if="showPulse"
        class="absolute -top-0.5 -right-0.5 w-2.5 h-2.5 rounded-full bg-brand-500 ring-2 ring-white animate-pulse"
      ></span>
    </div>

    <!-- Text content (for horizontal or stacked variants) -->
    <div v-if="variant !== 'icon'" :class="['flex flex-col min-w-0', textWrapperClass]">
      <div class="flex items-center gap-1.5">
        <span
          :class="[
            'font-black tracking-tight leading-none uppercase font-sans',
            titleSizeClass,
            dark ? 'text-white' : 'text-stone-900'
          ]"
        >
          Bússola
        </span>
        <span
          v-if="showBadge"
          :class="[
            'text-[9px] uppercase font-extrabold tracking-wider px-1.5 py-0.5 rounded-md leading-none',
            dark
              ? 'bg-white/20 text-white backdrop-blur-sm'
              : 'bg-brand-100 text-brand-700 border border-brand-200/60'
          ]"
        >
          {{ badgeText }}
        </span>
      </div>

      <!-- Slogan -->
      <p
        v-if="showSlogan"
        :class="[
          'font-bold tracking-wide uppercase leading-tight mt-1',
          sloganSizeClass,
          dark ? 'text-amber-200' : 'text-brand-600'
        ]"
      >
        {{ sloganText }}
      </p>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import logoIconSrc from '../assets/logo-bussola-icon.png'

const props = defineProps({
  variant: {
    type: String,
    default: 'horizontal',
    validator: (v) => ['horizontal', 'stacked', 'icon'].includes(v)
  },
  size: {
    type: String,
    default: 'md',
    validator: (v) => ['sm', 'md', 'lg', 'xl'].includes(v)
  },
  showSlogan: {
    type: Boolean,
    default: true
  },
  sloganText: {
    type: String,
    default: 'Guiando sua jornada de planejamento!'
  },
  showBadge: {
    type: Boolean,
    default: false
  },
  badgeText: {
    type: String,
    default: 'PEI'
  },
  dark: {
    type: Boolean,
    default: false
  },
  interactive: {
    type: Boolean,
    default: false
  },
  showPulse: {
    type: Boolean,
    default: false
  }
})

const iconSrc = computed(() => logoIconSrc)

const containerClass = computed(() => {
  if (props.variant === 'stacked') {
    return 'flex-col text-center gap-2'
  }
  return 'flex-row gap-3'
})

const iconContainerClass = computed(() => {
  switch (props.size) {
    case 'sm':
      return 'w-8 h-8'
    case 'lg':
      return 'w-14 h-14'
    case 'xl':
      return 'w-20 h-20'
    case 'md':
    default:
      return 'w-10 h-10'
  }
})

const iconImgClass = computed(() => {
  switch (props.size) {
    case 'sm':
      return 'w-8 h-8'
    case 'lg':
      return 'w-14 h-14'
    case 'xl':
      return 'w-20 h-20'
    case 'md':
    default:
      return 'w-10 h-10'
  }
})

const textWrapperClass = computed(() => {
  if (props.variant === 'stacked') {
    return 'items-center'
  }
  return 'justify-center'
})

const titleSizeClass = computed(() => {
  switch (props.size) {
    case 'sm':
      return 'text-base font-black'
    case 'lg':
      return 'text-2xl font-black tracking-tight'
    case 'xl':
      return 'text-4xl font-black tracking-tight'
    case 'md':
    default:
      return 'text-lg font-black'
  }
})

const sloganSizeClass = computed(() => {
  switch (props.size) {
    case 'sm':
      return 'text-[8.5px] tracking-wider'
    case 'lg':
      return 'text-xs tracking-wider'
    case 'xl':
      return 'text-sm tracking-widest'
    case 'md':
    default:
      return 'text-[9.5px] tracking-wider'
  }
})
</script>
