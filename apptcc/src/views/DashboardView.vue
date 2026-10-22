<template>
  <div class="space-y-6">
    <div class="bg-gradient-to-r from-brand-600 via-brand-500 to-amber-500 rounded-3xl p-6 lg:p-8 text-white shadow-soft relative overflow-hidden flex flex-col lg:flex-row items-start lg:items-center justify-between gap-6">
      <img
        src="/logo-bussola-icon.png"
        alt="Bússola Marca d'água"
        class="absolute -right-10 -bottom-10 w-72 h-72 object-contain opacity-15 pointer-events-none transform rotate-12 blur-[0.5px]"
      />
      <div class="absolute -left-10 -top-10 w-64 h-64 bg-white/10 rounded-full blur-2xl pointer-events-none"></div>

      <div class="relative z-10 max-w-2xl space-y-3">
        <div class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-white/20 backdrop-blur-md text-xs font-black tracking-wide border border-white/20 shadow-xs">
          <img src="/logo-bussola-icon.png" alt="Bússola" class="w-4 h-4 object-contain brightness-110 drop-shadow" />
          <span class="tracking-wider uppercase font-black">BÚSSOLA</span>
          <span class="text-white/60">&bull;</span>
          <span class="text-amber-100 font-bold uppercase tracking-wide text-[10px]">Guiando sua jornada de planejamento!</span>
        </div>
        <h2 class="text-2xl lg:text-3xl font-black tracking-tight leading-tight">
          Olá, {{ teacherName }}! Seu ambiente inclusivo está {{ adaptationRate }} adaptado.
        </h2>
        <p class="text-xs lg:text-sm text-brand-50 leading-relaxed font-medium">
          Acompanhamento centralizado de turmas, sequências didáticas DUA e estudantes com Plano Educacional Individualizado (PEI).
        </p>
        <div class="flex items-center gap-3 pt-2 flex-wrap">
          <router-link
            to="/planejar"
            class="px-4 py-2 bg-white text-stone-900 hover:bg-brand-50 active:scale-95 font-bold text-xs rounded-xl shadow-md transition-all flex items-center gap-2"
          >
            <span>Ir para Planejamentos</span>
            <ArrowRight class="w-3.5 h-3.5 text-brand-600" />
          </router-link>
          <router-link
            to="/cadastrar"
            class="px-4 py-2 bg-stone-900/30 hover:bg-stone-900/40 border border-white/20 font-bold text-xs rounded-xl backdrop-blur-md transition-all"
          >
            Cadastrar Turma ou Aluno
          </router-link>
          <button
            @click="isOnboardingOpen = true"
            class="px-3.5 py-2 bg-amber-400/30 hover:bg-amber-400/40 border border-amber-200/40 text-amber-100 font-bold text-xs rounded-xl backdrop-blur-md transition-all flex items-center gap-1.5"
          >
            <Sparkles class="w-3.5 h-3.5 text-amber-200" />
            <span>Tour Interativo</span>
          </button>
        </div>
      </div>

      <div class="relative z-10 hidden xl:flex flex-col items-center justify-center p-5 rounded-2xl bg-white/15 backdrop-blur-md border border-white/25 shadow-inner text-center min-w-[210px]">
        <JessAvatar2D size="lg" badge shape="rounded" />
        <span class="font-black text-sm uppercase tracking-wider text-white mt-2 font-sans">JESS COPILOTO</span>
        <span class="text-[9.5px] font-extrabold text-amber-200 uppercase tracking-widest mt-0.5">Assistente Bússola Ativa</span>
      </div>
    </div>

    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
      <div
        v-for="stat in metricCards"
        :key="stat.title"
        class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft flex items-center gap-4 hover:border-brand-300 transition-colors group"
      >
        <div :class="['w-12 h-12 rounded-2xl flex items-center justify-center flex-shrink-0 group-hover:scale-105 transition-transform', stat.bgClass, stat.textClass]">
          <component :is="stat.icon" class="w-6 h-6" />
        </div>
        <div class="flex-1 min-w-0">
          <p class="text-xs font-semibold text-pastel-muted truncate">{{ stat.title }}</p>
          <div class="flex items-baseline gap-2 mt-0.5">
            <span class="text-2xl font-black text-stone-900">{{ stat.value }}</span>
            <span :class="['text-[10px] font-bold px-1.5 py-0.5 rounded', stat.badgeClass]">
              {{ stat.badge }}
            </span>
          </div>
          <p class="text-[10px] text-stone-400 mt-0.5 truncate">{{ stat.subtext }}</p>
        </div>
      </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <div class="lg:col-span-2 bg-white rounded-2xl border border-pastel-border shadow-soft p-6 space-y-4">
        <div class="flex items-center justify-between">
          <div>
            <h3 class="font-black text-base text-stone-900">Planejamentos em Andamento</h3>
            <p class="text-xs text-pastel-muted">Sequências estruturadas por momentos DUA e alinhamento BNCC</p>
          </div>
          <router-link
            to="/planejar"
            class="text-xs font-bold text-brand-600 hover:text-brand-800 flex items-center gap-1"
          >
            <span>Ver Todos</span>
            <ChevronRight class="w-3.5 h-3.5" />
          </router-link>
        </div>

        <div v-if="recentPlans.length > 0" class="space-y-3">
          <div
            v-for="plan in recentPlans"
            :key="plan.id"
            class="p-4 rounded-xl border border-pastel-border bg-pastel-surface/40 hover:bg-white hover:border-brand-300 hover:shadow-soft transition-all flex flex-col sm:flex-row sm:items-center justify-between gap-3"
          >
            <div class="space-y-1">
              <div class="flex items-center gap-2">
                <span class="text-[10px] font-extrabold uppercase px-2 py-0.5 rounded bg-brand-100 text-brand-800">
                  {{ plan.className }}
                </span>
                <span class="text-xs font-bold text-stone-900">{{ plan.title }}</span>
              </div>
              <p class="text-xs text-stone-500">{{ plan.type }} &bull; {{ plan.subject }}</p>
            </div>

            <div class="flex items-center gap-3">
              <span class="text-[11px] font-semibold text-emerald-700 bg-emerald-50 px-2.5 py-1 rounded-full border border-emerald-200">
                {{ plan.status }}
              </span>
              <router-link
                to="/planejar"
                class="p-2 bg-white border border-stone-200 hover:border-brand-400 hover:text-brand-600 rounded-lg text-xs font-bold transition-colors"
              >
                <ArrowRight class="w-4 h-4" />
              </router-link>
            </div>
          </div>
        </div>
        <div v-else class="text-center py-8 bg-pastel-surface/30 rounded-xl border border-dashed border-pastel-border">
          <p class="text-xs font-bold text-stone-600">Nenhum planejamento registrado ainda.</p>
          <p class="text-[11px] text-pastel-muted mt-1">Crie sequências didáticas adaptativas alinhadas ao DUA e BNCC.</p>
        </div>
      </div>

      <div class="bg-white rounded-2xl border border-pastel-border shadow-soft p-6 space-y-4">
        <div class="flex items-center justify-between">
          <h3 class="font-black text-base text-stone-900">Alertas de Adaptação</h3>
          <span class="flex h-2.5 w-2.5 relative">
            <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-amber-400 opacity-75"></span>
            <span class="relative inline-flex rounded-full h-2.5 w-2.5 bg-amber-500"></span>
          </span>
        </div>

        <div v-if="alerts.length > 0" class="space-y-3">
          <div
            v-for="alert in alerts"
            :key="alert.id"
            :class="[
              'p-3.5 rounded-xl border space-y-1',
              alert.type === 'warning' ? 'bg-amber-50/70 border-amber-200/80' :
              alert.type === 'success' ? 'bg-emerald-50/70 border-emerald-200/80' :
              'bg-blue-50/70 border-blue-200/80'
            ]"
          >
            <div class="flex items-center justify-between">
              <span
                :class="[
                  'text-xs font-bold',
                  alert.type === 'warning' ? 'text-amber-900' :
                  alert.type === 'success' ? 'text-emerald-900' :
                  'text-blue-900'
                ]"
              >
                {{ alert.studentName }}
              </span>
              <span
                :class="[
                  'text-[10px] font-bold',
                  alert.type === 'warning' ? 'text-amber-700' :
                  alert.type === 'success' ? 'text-emerald-700' :
                  'text-blue-700'
                ]"
              >
                {{ alert.badge }}
              </span>
            </div>
            <p
              :class="[
                'text-xs leading-relaxed',
                alert.type === 'warning' ? 'text-amber-800' :
                alert.type === 'success' ? 'text-emerald-800' :
                'text-blue-800'
              ]"
            >
              {{ alert.text }}
            </p>
          </div>
        </div>
        <div v-else class="text-center py-6 bg-pastel-surface/30 rounded-xl border border-dashed border-pastel-border">
          <p class="text-xs font-bold text-stone-600">Sem alertas pendentes no momento.</p>
          <p class="text-[11px] text-pastel-muted mt-0.5">Os perfis de estudantes e revisões de PEI estão em dia.</p>
        </div>

        <router-link
          to="/forum"
          class="w-full flex items-center justify-center gap-2 py-2.5 rounded-xl bg-pastel-surface hover:bg-brand-50 border border-pastel-border text-xs font-bold text-stone-700 hover:text-brand-700 transition-colors"
        >
          <span>Acessar Fórum da Comunidade</span>
          <ArrowRight class="w-3.5 h-3.5" />
        </router-link>
      </div>
    </div>

    <div class="p-6 rounded-3xl bg-pastel-sand border border-brand-200/80 shadow-soft">
      <div class="flex flex-col md:flex-row md:items-center justify-between gap-4 pb-4 border-b border-brand-100">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 rounded-xl bg-white border border-brand-200 shadow-xs flex items-center justify-center flex-shrink-0">
            <img src="/logo-bussola-icon.png" alt="Bússola" class="w-7 h-7 object-contain" />
          </div>
          <div>
            <h3 class="font-black text-sm uppercase tracking-tight text-stone-900 font-sans">
              Jornada de Planejamento Bússola
            </h3>
            <p class="text-xs text-brand-600 font-bold uppercase tracking-wider">
              Guiando sua jornada de planejamento!
            </p>
          </div>
        </div>
        <div class="flex items-center gap-2 text-xs font-semibold text-stone-600">
          <span class="w-2 h-2 rounded-full bg-brand-500"></span>
          <span>4 etapas integradas &bull; DUA, PEI & BNCC</span>
        </div>
      </div>

      <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 pt-4">
        <div class="p-4 rounded-2xl bg-white border border-pastel-border shadow-2xs hover:border-brand-300 transition-all">
          <div class="flex items-center justify-between mb-2">
            <span class="text-[10px] font-black px-2 py-0.5 rounded bg-brand-100 text-brand-700">ETAPA 01</span>
            <span class="text-xs font-bold text-stone-400">01 / 04</span>
          </div>
          <h4 class="text-xs font-black text-stone-800">Diagnóstico & PEI Ativo</h4>
          <p class="text-[11px] text-stone-500 mt-1 leading-relaxed">Mapeamento individualizado de barreiras, habilidades e metas personalizadas.</p>
        </div>

        <div class="p-4 rounded-2xl bg-white border border-pastel-border shadow-2xs hover:border-brand-300 transition-all">
          <div class="flex items-center justify-between mb-2">
            <span class="text-[10px] font-black px-2 py-0.5 rounded bg-amber-100 text-amber-800">ETAPA 02</span>
            <span class="text-xs font-bold text-stone-400">02 / 04</span>
          </div>
          <h4 class="text-xs font-black text-stone-800">Diretrizes DUA & Acessibilidade</h4>
          <p class="text-[11px] text-stone-500 mt-1 leading-relaxed">Engajamento, representação e expressão com recursos assistivos calibrados.</p>
        </div>

        <div class="p-4 rounded-2xl bg-white border border-pastel-border shadow-2xs hover:border-brand-300 transition-all">
          <div class="flex items-center justify-between mb-2">
            <span class="text-[10px] font-black px-2 py-0.5 rounded bg-orange-100 text-orange-800">ETAPA 03</span>
            <span class="text-xs font-bold text-stone-400">03 / 04</span>
          </div>
          <h4 class="text-xs font-black text-stone-800">Momentos Pedagógicos</h4>
          <p class="text-[11px] text-stone-500 mt-1 leading-relaxed">Sequenciamento didático adaptativo conectado ao plano de aula do professor.</p>
        </div>

        <div class="p-4 rounded-2xl bg-white border border-pastel-border shadow-2xs hover:border-brand-300 transition-all">
          <div class="flex items-center justify-between mb-2">
            <span class="text-[10px] font-black px-2 py-0.5 rounded bg-emerald-100 text-emerald-800">ETAPA 04</span>
            <span class="text-xs font-bold text-stone-400">04 / 04</span>
          </div>
          <h4 class="text-xs font-black text-stone-800">Evidências & Central GED</h4>
          <p class="text-[11px] text-stone-500 mt-1 leading-relaxed">Acompanhamento contínuo da evolução, portfólios e relatórios compartilhados.</p>
        </div>
      </div>
    </div>

    <OnboardingModal
      :is-open="isOnboardingOpen"
      @close="isOnboardingOpen = false"
    />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import JessAvatar2D from '../components/JessAvatar2D.vue'
import OnboardingModal from '../components/OnboardingModal.vue'
import { dashboardApi } from '../services/api'
import { useAuth } from '../composables/useAuth'
import {
  Users,
  GraduationCap,
  Layers,
  Activity,
  ArrowRight,
  ChevronRight,
  Sparkles
} from 'lucide-vue-next'

const { currentUser } = useAuth()
const isOnboardingOpen = ref(false)

const teacherName = computed(() => currentUser.value?.name || 'Docente')
const adaptationRate = ref('0.0%')

const metricCards = ref([
  {
    title: 'Total de Estudantes',
    value: '0',
    badge: '0 Turmas Ativas',
    subtext: 'Matrículas ativas no ano letivo 2026',
    icon: GraduationCap,
    bgClass: 'bg-brand-50',
    textClass: 'text-brand-600',
    badgeClass: 'bg-emerald-50 text-emerald-700'
  },
  {
    title: 'Estudantes com PEI',
    value: '0',
    badge: '0.0% do corpo discente',
    subtext: 'Acompanhamento inclusivo ativo',
    icon: Users,
    bgClass: 'bg-amber-50',
    textClass: 'text-amber-600',
    badgeClass: 'bg-amber-50 text-amber-700'
  },
  {
    title: 'Índice de Adaptação DUA',
    value: '0.0%',
    badge: 'Métrica Consolidada',
    subtext: 'Alinhamento com a BNCC e DUA',
    icon: Activity,
    bgClass: 'bg-orange-50',
    textClass: 'text-orange-600',
    badgeClass: 'bg-emerald-50 text-emerald-700'
  },
  {
    title: 'Planos DUA Validados',
    value: '0',
    badge: '0 Ativos',
    subtext: 'Rotinas com estratégias inclusivas',
    icon: Layers,
    bgClass: 'bg-rose-50',
    textClass: 'text-rose-600',
    badgeClass: 'bg-brand-50 text-brand-700'
  }
])

const recentPlans = ref([])
const alerts = ref([])

async function loadDashboardData() {
  try {
    const [metricsRes, plansRes, alertsRes] = await Promise.all([
      dashboardApi.getMetrics().catch(e => {
        console.warn('Erro ao carregar métricas:', e)
        return null
      }),
      dashboardApi.getRecentPlans().catch(e => {
        console.warn('Erro ao carregar planos:', e)
        return null
      }),
      dashboardApi.getAlerts().catch(e => {
        console.warn('Erro ao carregar alertas:', e)
        return null
      })
    ])

    if (metricsRes?.metricCards) {
      metricCards.value = metricsRes.metricCards.map((card, idx) => ({
        ...card,
        icon: idx === 0 ? GraduationCap : idx === 1 ? Users : idx === 2 ? Activity : Layers
      }))
      if (metricsRes.metricCards[2]?.value) {
        adaptationRate.value = String(metricsRes.metricCards[2].value)
      }
    }

    if (Array.isArray(plansRes) && plansRes.length > 0) {
      recentPlans.value = plansRes
    }

    if (Array.isArray(alertsRes) && alertsRes.length > 0) {
      alerts.value = alertsRes
    }
  } catch (err) {
    console.error('Erro geral ao inicializar dashboard:', err)
  }
}

onMounted(() => {
  loadDashboardData()
  const isDone = localStorage.getItem('bussola_onboarding_done')
  if (!isDone) {
    isOnboardingOpen.value = true
  }
})
</script>
