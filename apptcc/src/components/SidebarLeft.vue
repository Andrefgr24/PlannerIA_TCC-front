<template>
  <aside class="w-[260px] bg-white border-r border-pastel-border flex flex-col justify-between flex-shrink-0 select-none z-20">
    <div>
      <div class="p-4 border-b border-pastel-border/70">
        <BrandLogo
          variant="horizontal"
          size="sm"
          show-badge
          badge-text="PEI"
          slogan-text="Guiando sua jornada de planejamento!"
        />
      </div>

      <nav class="p-3 space-y-1">
        <router-link
          v-for="item in menuItems"
          :key="item.path"
          :to="item.path"
          :class="[
            'w-full flex items-center gap-3 px-3.5 py-2.5 rounded-xl text-xs font-bold transition-all duration-200 group text-left',
            $route.path === item.path || ($route.path.startsWith(item.path) && item.path !== '/dashboard')
              ? 'bg-gradient-to-r from-brand-500 to-brand-400 text-white shadow-md shadow-brand-500/25'
              : 'text-stone-600 hover:text-brand-700 hover:bg-brand-50'
          ]"
        >
          <component
            :is="item.icon"
            :class="[
              'w-5 h-5 transition-transform group-hover:scale-110 flex-shrink-0',
              $route.path === item.path || ($route.path.startsWith(item.path) && item.path !== '/dashboard')
                ? 'text-white'
                : 'text-stone-400 group-hover:text-brand-500'
            ]"
          />
          <span class="flex-1 truncate">{{ item.label }}</span>
          <span
            v-if="item.badge"
            :class="[
              'text-[10px] font-extrabold px-2 py-0.5 rounded-full',
              $route.path === item.path || ($route.path.startsWith(item.path) && item.path !== '/dashboard')
                ? 'bg-white/20 text-white'
                : 'bg-brand-100 text-brand-700'
            ]"
          >
            {{ item.badge }}
          </span>
        </router-link>
      </nav>
    </div>

    <div class="p-3 border-t border-pastel-border/70 space-y-2.5">
      <div class="p-3 bg-brand-50/80 rounded-xl border border-brand-200/70">
        <div class="flex items-center gap-2 mb-1.5">
          <Sparkles class="w-4 h-4 text-brand-500" />
          <span class="text-xs font-bold text-brand-900">Modo Adaptativo Ativo</span>
        </div>
        <p class="text-[11px] text-stone-600 leading-relaxed">
          DUA calibrado com as diretrizes da BNCC e do PEI 2026.
        </p>
      </div>

      <div class="flex items-center justify-between p-2 rounded-xl bg-pastel-surface/60 border border-pastel-border/60">
        <div class="flex items-center gap-2.5 min-w-0 flex-1">
          <div class="w-9 h-9 rounded-full bg-brand-100 border-2 border-brand-200 flex items-center justify-center text-brand-800 font-extrabold text-xs flex-shrink-0">
            {{ userInitials }}
          </div>
          <div class="flex-1 min-w-0">
            <p class="text-xs font-bold text-stone-800 truncate">{{ userName }}</p>
            <p class="text-[10.5px] text-pastel-muted truncate">{{ userSubtitle }}</p>
          </div>
        </div>

        <button
          type="button"
          @click="handleLogout"
          class="p-1.5 rounded-lg text-stone-400 hover:text-rose-600 hover:bg-rose-50 transition-colors flex-shrink-0 cursor-pointer"
          title="Sair / Trocar de conta"
        >
          <LogOut class="w-4 h-4" />
        </button>
      </div>
    </div>
  </aside>
</template>

<script setup>
import { computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import BrandLogo from './BrandLogo.vue'
import { useAuth } from '../composables/useAuth'
import {
  LayoutDashboard,
  Users,
  GraduationCap,
  UserPlus,
  Layers,
  FolderArchive,
  MessageSquare,
  Bot,
  HelpCircle,
  LogOut,
  Sparkles
} from 'lucide-vue-next'

const $route = useRoute()
const router = useRouter()
const { currentUser, logoutTeacher } = useAuth()

const userName = computed(() => currentUser.value?.name || 'Professor(a)')
const userInitials = computed(() => currentUser.value?.avatarInitials || 'PR')
const userSubtitle = computed(() => {
  if (currentUser.value?.areas && currentUser.value.areas.length > 0) {
    return currentUser.value.areas.join(' • ')
  }
  return 'Docente'
})

function handleLogout() {
  logoutTeacher()
  router.push('/login')
}

const menuItems = [
  { path: '/dashboard', label: 'Dashboard', icon: LayoutDashboard },
  { path: '/turmas', label: 'Gestão de Turmas', icon: Users, badge: 'Visão Geral' },
  { path: '/estudantes', label: 'Gestão de Alunos', icon: GraduationCap, badge: 'Matriz' },
  { path: '/cadastrar', label: 'Cadastros', icon: UserPlus, badge: 'Novo' },
  { path: '/planejar', label: 'Planejar', icon: Layers, badge: 'DUA' },
  { path: '/ged', label: 'Central GED', icon: FolderArchive, badge: 'Docs' },
  { path: '/forum', label: 'Fórum da Comunidade', icon: MessageSquare, badge: 'Aberto' },
  { path: '/jess', label: 'JESS (IA)', icon: Bot, badge: 'Chat 2D' },
  { path: '/ajuda', label: 'Ajuda & Guia', icon: HelpCircle }
]
</script>
