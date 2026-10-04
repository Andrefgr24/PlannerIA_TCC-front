<template>
  <header class="h-16 bg-white border-b border-pastel-border px-6 flex items-center justify-between flex-shrink-0 z-10 select-none">
    <div class="flex items-center gap-4">
      <div class="relative w-72 sm:w-80">
        <Search class="w-4 h-4 text-stone-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
        <input
          v-model="searchQuery"
          type="text"
          placeholder="Buscar aluno, turma, adaptação ou plano..."
          class="w-full bg-pastel-surface border border-pastel-border/80 pl-10 pr-4 py-2 rounded-xl text-xs focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20 transition-all placeholder:text-stone-400 text-stone-700"
        />
      </div>

      <div class="hidden md:flex items-center gap-2 px-3 py-1.5 bg-pastel-peach/60 border border-brand-200/70 rounded-xl text-xs font-semibold text-brand-900">
        <Calendar class="w-3.5 h-3.5 text-brand-600" />
        <span>Ano Letivo 2026 &bull; 1º Bimestre</span>
      </div>

      <div class="hidden xl:flex items-center gap-2 px-3 py-1.5 bg-brand-50/70 border border-brand-200/60 rounded-xl text-xs font-bold text-brand-700">
        <img src="/logo-bussola-icon.png" alt="Bússola" class="w-4 h-4 object-contain" />
        <span class="tracking-wide">Guiando sua jornada de planejamento!</span>
      </div>
    </div>

    <div class="flex items-center gap-3">
      <button
        @click="$emit('open-onboarding')"
        class="hidden sm:flex items-center gap-1.5 px-3 py-1.5 rounded-xl border border-brand-200 bg-brand-50/50 hover:bg-brand-100 text-brand-800 text-xs font-bold transition-all"
      >
        <Sparkles class="w-3.5 h-3.5 text-brand-600" />
        <span>Tour / Tutorial</span>
      </button>

      <router-link
        to="/planejar"
        class="flex items-center gap-2 px-3.5 py-2 bg-brand-500 hover:bg-brand-600 active:scale-95 text-white rounded-xl text-xs font-bold transition-all shadow-sm shadow-brand-500/30"
      >
        <Plus class="w-4 h-4" />
        <span>Novo Planejamento</span>
      </router-link>

      <div class="relative">
        <button class="p-2 rounded-xl text-stone-500 hover:text-stone-800 hover:bg-stone-100 transition-colors relative">
          <Bell class="w-4 h-4" />
          <span class="absolute top-1.5 right-1.5 w-2 h-2 bg-brand-500 rounded-full ring-2 ring-white"></span>
        </button>
      </div>

      <router-link
        to="/ajuda"
        class="p-2 rounded-xl text-stone-500 hover:text-stone-800 hover:bg-stone-100 transition-colors"
      >
        <HelpCircle class="w-4 h-4" />
      </router-link>
    </div>
  </header>
</template>

<script setup>
import { ref } from 'vue'
import {
  Search,
  Calendar,
  Bell,
  HelpCircle,
  Plus,
  Sparkles
} from 'lucide-vue-next'

const searchQuery = ref('')
defineEmits(['open-onboarding'])
</script>
