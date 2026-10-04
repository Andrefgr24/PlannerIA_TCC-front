<template>
  <div class="fixed bottom-6 right-6 z-40 flex flex-col items-end pointer-events-auto select-none">
    <transition
      enter-active-class="transition duration-200 ease-out"
      enter-from-class="transform scale-95 opacity-0 translate-y-2"
      enter-to-class="transform scale-100 opacity-100 translate-y-0"
      leave-active-class="transition duration-150 ease-in"
      leave-from-class="transform scale-100 opacity-100 translate-y-0"
      leave-to-class="transform scale-95 opacity-0 translate-y-2"
    >
      <div
        v-if="isOpen"
        class="w-80 sm:w-96 rounded-3xl bg-white shadow-2xl border border-brand-200/90 overflow-hidden mb-3.5 animate-in"
      >
        <div class="p-4 bg-gradient-to-r from-brand-600 via-brand-500 to-amber-500 text-white flex items-center justify-between">
          <div class="flex items-center gap-3">
            <JessAvatar2D size="sm" badge />
            <div>
              <div class="flex items-center gap-1.5">
                <span class="font-black text-sm tracking-tight">JESS</span>
                <span class="text-[9px] uppercase font-black px-1.5 py-0.2 rounded-full bg-white/25 text-white">IA 2D</span>
              </div>
              <p class="text-[10.5px] text-amber-100 font-medium">
                Guiando sua jornada de planejamento
              </p>
            </div>
          </div>
          <button
            @click="isOpen = false"
            class="p-1.5 rounded-full hover:bg-white/20 text-white transition-colors"
          >
            <X class="w-4 h-4" />
          </button>
        </div>

        <div class="p-4 space-y-2 bg-pastel-surface/40">
          <p class="text-xs font-bold text-stone-700 px-1">
            Opções Contextuais Rápidas:
          </p>

          <button
            @click="goToChat"
            class="w-full flex items-center justify-between p-3 rounded-2xl bg-white border border-pastel-border hover:border-brand-300 hover:shadow-soft text-left transition-all group"
          >
            <div class="flex items-center gap-3">
              <div class="w-9 h-9 rounded-xl bg-brand-50 text-brand-600 flex items-center justify-center group-hover:scale-105 transition-transform">
                <MessageSquareText class="w-5 h-5" />
              </div>
              <div>
                <span class="text-xs font-black text-stone-900 block">Abrir Chat Dedicado</span>
                <span class="text-[10px] text-stone-500 block">Conversa interativa e histórico lateral</span>
              </div>
            </div>
            <ChevronRight class="w-4 h-4 text-stone-400 group-hover:text-brand-600 group-hover:translate-x-0.5 transition-all" />
          </button>

          <button
            @click="goToNewStudent"
            class="w-full flex items-center justify-between p-3 rounded-2xl bg-white border border-pastel-border hover:border-brand-300 hover:shadow-soft text-left transition-all group"
          >
            <div class="flex items-center gap-3">
              <div class="w-9 h-9 rounded-xl bg-amber-50 text-amber-700 flex items-center justify-center group-hover:scale-105 transition-transform">
                <UserPlus class="w-5 h-5" />
              </div>
              <div>
                <span class="text-xs font-black text-stone-900 block">Cadastrar Aluno & PEI</span>
                <span class="text-[10px] text-stone-500 block">Formulário com transição para plano individual</span>
              </div>
            </div>
            <ChevronRight class="w-4 h-4 text-stone-400 group-hover:text-brand-600 group-hover:translate-x-0.5 transition-all" />
          </button>

          <button
            @click="goToPlanning"
            class="w-full flex items-center justify-between p-3 rounded-2xl bg-white border border-pastel-border hover:border-brand-300 hover:shadow-soft text-left transition-all group"
          >
            <div class="flex items-center gap-3">
              <div class="w-9 h-9 rounded-xl bg-orange-50 text-orange-700 flex items-center justify-center group-hover:scale-105 transition-transform">
                <Sparkles class="w-5 h-5" />
              </div>
              <div>
                <span class="text-xs font-black text-stone-900 block">Sugerir Estratégia DUA</span>
                <span class="text-[10px] text-stone-500 block">Explorar modelos e matrizes de planejamento</span>
              </div>
            </div>
            <ChevronRight class="w-4 h-4 text-stone-400 group-hover:text-brand-600 group-hover:translate-x-0.5 transition-all" />
          </button>

          <button
            @click="goToGed"
            class="w-full flex items-center justify-between p-3 rounded-2xl bg-white border border-pastel-border hover:border-brand-300 hover:shadow-soft text-left transition-all group"
          >
            <div class="flex items-center gap-3">
              <div class="w-9 h-9 rounded-xl bg-purple-50 text-purple-700 flex items-center justify-center group-hover:scale-105 transition-transform">
                <FolderArchive class="w-5 h-5" />
              </div>
              <div>
                <span class="text-xs font-black text-stone-900 block">Central GED & Documentos</span>
                <span class="text-[10px] text-stone-500 block">Documentos e laudos vinculados a estudantes</span>
              </div>
            </div>
            <ChevronRight class="w-4 h-4 text-stone-400 group-hover:text-brand-600 group-hover:translate-x-0.5 transition-all" />
          </button>

          <button
            @click="openOnboarding"
            class="w-full flex items-center justify-between p-3 rounded-2xl bg-white border border-pastel-border hover:border-brand-300 hover:shadow-soft text-left transition-all group"
          >
            <div class="flex items-center gap-3">
              <div class="w-9 h-9 rounded-xl bg-emerald-50 text-emerald-700 flex items-center justify-center group-hover:scale-105 transition-transform">
                <HelpCircle class="w-5 h-5" />
              </div>
              <div>
                <span class="text-xs font-black text-stone-900 block">Rever Tour de Boas-Vindas</span>
                <span class="text-[10px] text-stone-500 block">Tutorial interativo das telas da plataforma</span>
              </div>
            </div>
            <ChevronRight class="w-4 h-4 text-stone-400 group-hover:text-brand-600 group-hover:translate-x-0.5 transition-all" />
          </button>
        </div>
      </div>
    </transition>

    <button
      @click="isOpen = !isOpen"
      :class="[
        'h-14 px-4 sm:px-5 rounded-2xl bg-gradient-to-r from-brand-600 via-brand-500 to-amber-500 text-white shadow-xl shadow-brand-500/30 hover:shadow-brand-500/50 hover:scale-105 active:scale-95 transition-all duration-300 flex items-center gap-3 border border-white/25 group',
        isOpen ? 'ring-4 ring-brand-300/40' : ''
      ]"
    >
      <JessAvatar2D size="sm" badge />
      <div class="text-left">
        <div class="flex items-center gap-1.5">
          <span class="font-black text-sm tracking-tight leading-none text-white">JESS</span>
          <span class="text-[9px] uppercase font-black px-1.5 py-0.2 rounded bg-white/20 text-white leading-tight">IA 2D</span>
        </div>
        <span class="text-[10px] text-amber-100 font-medium">Assistente Virtual</span>
      </div>
    </button>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import JessAvatar2D from './JessAvatar2D.vue'
import {
  X,
  ChevronRight,
  MessageSquareText,
  UserPlus,
  Sparkles,
  HelpCircle,
  FolderArchive
} from 'lucide-vue-next'

const emit = defineEmits(['open-onboarding'])
const router = useRouter()
const isOpen = ref(false)

function goToChat() {
  isOpen.value = false
  router.push('/jess')
}

function goToNewStudent() {
  isOpen.value = false
  router.push('/cadastrar?tab=aluno')
}

function goToPlanning() {
  isOpen.value = false
  router.push('/planejar')
}

function goToGed() {
  isOpen.value = false
  router.push('/ged')
}

function openOnboarding() {
  isOpen.value = false
  emit('open-onboarding')
}
</script>
