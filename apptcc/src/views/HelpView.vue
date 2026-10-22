<template>
  <div class="space-y-6">
    <div class="bg-gradient-to-r from-brand-600 via-brand-500 to-amber-500 rounded-3xl p-6 lg:p-8 text-white shadow-soft relative overflow-hidden flex flex-col sm:flex-row items-start sm:items-center justify-between gap-6">
      <div class="relative z-10 max-w-xl space-y-2">
        <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/20 backdrop-blur-sm text-xs font-bold">
          <HelpCircle class="w-3.5 h-3.5" />
          Central de Ajuda & Tutoriais
        </span>
        <h2 class="text-2xl lg:text-3xl font-black tracking-tight">
          Guia de Uso da Plataforma Bússola
        </h2>
        <p class="text-xs sm:text-sm text-brand-100 leading-relaxed">
          Tutoriais interativos, orientações sobre o protocolo PEI, estratégias DUA e funcionamento de cada tela.
        </p>
        <div class="pt-2">
          <button
            @click="isOnboardingOpen = true"
            class="px-5 py-2.5 rounded-xl bg-white text-brand-900 font-bold text-xs shadow-md hover:bg-brand-50 active:scale-95 transition-all flex items-center gap-2"
          >
            <Sparkles class="w-4 h-4 text-brand-600" />
            <span>Reabrir Tour de Boas-Vindas (Onboarding)</span>
          </button>
        </div>
      </div>

      <div class="relative z-10 flex-shrink-0 flex flex-col items-center">
        <JessAvatar2D size="xl" badge variant="bust" shape="rounded" />
        <span class="text-[10px] font-black uppercase tracking-wider text-amber-200 mt-1.5">JESS Copiloto</span>
      </div>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
      <div
        v-for="guide in guideCards"
        :key="guide.title"
        class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-3 hover:border-brand-300 transition-all"
      >
        <div :class="['w-10 h-10 rounded-xl flex items-center justify-center font-black', guide.colorClass]">
          <component :is="guide.icon" class="w-5 h-5" />
        </div>
        <div>
          <h3 class="font-black text-sm text-stone-900">{{ guide.title }}</h3>
          <p class="text-xs text-stone-500 mt-1 leading-relaxed">{{ guide.desc }}</p>
        </div>
        <router-link
          :to="guide.path"
          class="inline-flex items-center gap-1.5 text-xs font-bold text-brand-600 hover:text-brand-700 pt-1"
        >
          <span>Acessar funcionalidade</span>
          <ArrowRight class="w-3.5 h-3.5" />
        </router-link>
      </div>
    </div>

    <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-4">
      <h3 class="font-black text-base text-stone-900">Perguntas Frequentes & Diretrizes Pedagógicas</h3>

      <div class="space-y-3">
        <div
          v-for="(faq, idx) in faqs"
          :key="faq.q"
          class="rounded-xl border border-pastel-border bg-pastel-surface/40 p-4 space-y-1.5"
        >
          <div class="flex items-center justify-between cursor-pointer" @click="activeFaq = activeFaq === idx ? null : idx">
            <h4 class="text-xs font-black text-stone-800">{{ faq.q }}</h4>
            <span class="text-xs font-bold text-brand-600">{{ activeFaq === idx ? '−' : '+' }}</span>
          </div>
          <p v-if="activeFaq === idx" class="text-xs text-stone-600 leading-relaxed pt-1 border-t border-pastel-border/60 animate-in fade-in">
            {{ faq.a }}
          </p>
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
import { ref } from 'vue'
import JessAvatar2D from '../components/JessAvatar2D.vue'
import OnboardingModal from '../components/OnboardingModal.vue'
import {
  HelpCircle,
  Sparkles,
  LayoutDashboard,
  UserPlus,
  Layers,
  MessageSquare,
  Bot,
  ArrowRight
} from 'lucide-vue-next'

const isOnboardingOpen = ref(false)
const activeFaq = ref(0)

const guideCards = [
  {
    title: '1. Dashboard & Métricas',
    desc: 'Visão panorâmica de alunos, turmas, planejamentos e taxa de sucesso das adaptações ativas.',
    path: '/dashboard',
    icon: LayoutDashboard,
    colorClass: 'bg-brand-100 text-brand-700'
  },
  {
    title: '2. Cadastros & Transição PEI',
    desc: 'Criação de turmas públicas/privadas com importação e cadastro de alunos com protocolo PEI e Score.',
    path: '/cadastrar',
    icon: UserPlus,
    colorClass: 'bg-amber-100 text-amber-700'
  },
  {
    title: '3. Planejar & Modelos GED',
    desc: 'Cinco tipos de planejamentos (Anual, Bimestral/Trimestral, Mensal/Semanal, Diário/Plano de Aula e PEI) com campos exclusivos e repositório GED.',
    path: '/planejar',
    icon: Layers,
    colorClass: 'bg-orange-100 text-orange-700'
  },
  {
    title: '4. Fórum da Comunidade',
    desc: 'Espaço aberto e colaborativo para compartilhar relatos pedagógicos, dúvidas didáticas e alinhar práticas com a equipe.',
    path: '/forum',
    icon: MessageSquare,
    colorClass: 'bg-emerald-100 text-emerald-700'
  },
  {
    title: '5. Assistente JESS (IA 2D)',
    desc: 'Chat dedicado com histórico lateral e sugestões adaptativas em tempo real.',
    path: '/jess',
    icon: Bot,
    colorClass: 'bg-rose-100 text-rose-700'
  }
]

const faqs = [
  {
    q: 'Como funciona a transição de cadastro simples para PEI?',
    a: 'No menu Cadastrar > Subtela Aluno, basta ativar a chave "Protocolo PEI". O formulário revelará imediatamente os campos estruturados de diagnóstico, habilidades, barreiras, necessidades e metas sem perder os dados já preenchidos.'
  },
  {
    q: 'O que é o Score de Adaptações?',
    a: 'É uma ferramenta de rápida edição onde o professor registra se os recursos assistivos testados (ex: Time Timer, prancha ampliada, abafador de ruídos) foram "Muito Eficazes", "Parciais" ou "Requerem Ajuste", gerando um índice percentual de sucesso.'
  },
  {
    q: 'Quais tipos de arquivos podem ser importados nas turmas e no GED?',
    a: 'Tanto a importação de turmas quanto a Central GED aceitam documentos nos formatos .DOCX e .PDF com processamento direto na interface.'
  },
  {
    q: 'Como exportar um relatório do aluno para a coordenação ou família?',
    a: 'Acesse o menu Acompanhamento > Compartilhar & Exportar. Selecione o modelo desejado (PEI Completo, Dossiê de Scores ou Dinâmica de Turma), escolha entre PDF ou Word e clique em Gerar Relatório.'
  }
]
</script>
