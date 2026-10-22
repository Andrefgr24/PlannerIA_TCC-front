<template>
  <div
    v-if="isOpen"
    class="fixed inset-0 z-50 flex items-center justify-center p-4 bg-stone-900/60 backdrop-blur-sm animate-in fade-in duration-200"
  >
    <div class="relative w-full max-w-2xl overflow-hidden rounded-3xl bg-white shadow-2xl border border-pastel-border">
      <div class="relative bg-gradient-to-r from-brand-600 via-brand-500 to-amber-500 p-6 text-white sm:p-8">
        <button
          @click="closeModal"
          class="absolute top-5 right-5 flex h-9 w-9 items-center justify-center rounded-full bg-white/15 text-white hover:bg-white/25 transition-colors"
        >
          <X class="w-5 h-5" />
        </button>

        <div class="flex items-center gap-4">
          <JessAvatar2D size="lg" badge />
          <div>
            <span class="inline-flex items-center gap-1.5 rounded-full bg-white/20 px-3 py-0.5 text-xs font-bold text-white backdrop-blur-sm">
              <Sparkles class="w-3.5 h-3.5 text-amber-200" />
              Onboarding Interativo Bússola
            </span>
            <h2 class="mt-1 text-2xl font-black tracking-tight text-white sm:text-3xl">
              {{ steps[currentStep].title }}
            </h2>
            <p class="text-xs text-brand-100 sm:text-sm">
              {{ steps[currentStep].subtitle }}
            </p>
          </div>
        </div>
      </div>

      <div class="p-6 sm:p-8 space-y-6 bg-pastel-surface/40">
        <div class="flex items-center justify-between border-b border-pastel-border pb-4">
          <div class="flex gap-2">
            <span
              v-for="index in steps.length"
              :key="index"
              :class="[
                'h-2.5 rounded-full transition-all duration-300',
                currentStep === index - 1 ? 'w-8 bg-brand-500' : 'w-2.5 bg-brand-200'
              ]"
            />
          </div>
          <span class="text-xs font-extrabold text-stone-500 uppercase tracking-wider">
            Passo {{ currentStep + 1 }} de {{ steps.length }}
          </span>
        </div>

        <div v-if="currentStep === 0" class="rounded-2xl overflow-hidden border border-brand-200 shadow-soft relative">
          <img
            src="/jess-cockpit.jpg"
            alt="JESS no Cockpit Pedagógico"
            class="w-full h-36 sm:h-44 object-cover object-top"
          />
          <div class="absolute inset-0 bg-gradient-to-t from-stone-900/85 via-stone-900/20 to-transparent flex items-end p-4">
            <div class="text-white">
              <span class="text-[9.5px] uppercase font-black px-2 py-0.5 rounded-full bg-brand-500 text-white">Copiloto Bússola</span>
              <p class="text-xs font-bold mt-1 text-amber-100">Pronta para traçar a melhor rota inclusiva para cada um dos seus estudantes!</p>
            </div>
          </div>
        </div>

        <div class="grid grid-cols-1 gap-4 sm:grid-cols-3">
          <div
            v-for="card in steps[currentStep].features"
            :key="card.title"
            class="rounded-2xl border border-pastel-border bg-white p-4 shadow-soft transition-all hover:border-brand-300"
          >
            <div class="flex h-10 w-10 items-center justify-center rounded-xl bg-brand-100 text-brand-700">
              <component :is="card.icon" class="w-5 h-5" />
            </div>
            <h4 class="mt-3 text-sm font-black text-stone-800">
              {{ card.title }}
            </h4>
            <p class="mt-1 text-xs text-stone-500 leading-relaxed">
              {{ card.desc }}
            </p>
          </div>
        </div>

        <div class="rounded-2xl bg-amber-50/80 border border-amber-200 p-4 flex items-start gap-3">
          <Lightbulb class="w-5 h-5 text-amber-600 flex-shrink-0 mt-0.5" />
          <div class="text-xs text-amber-900 leading-relaxed">
            <p class="font-bold mb-0.5">{{ steps[currentStep].tipTitle }}</p>
            <p>{{ steps[currentStep].tipText }}</p>
          </div>
        </div>
      </div>

      <div class="flex flex-col-reverse sm:flex-row items-center justify-between gap-3 border-t border-pastel-border bg-white p-5 sm:px-8">
        <div class="flex items-center gap-2 flex-wrap">
          <button
            @click="sendToHelp"
            class="flex items-center gap-1.5 text-xs font-bold text-stone-600 hover:text-brand-600 transition-colors py-2 px-2.5 rounded-xl hover:bg-stone-50"
            title="Acessar o guia completo na central de ajuda"
          >
            <HelpCircle class="w-4 h-4 text-brand-500" />
            <span>Área de Ajuda</span>
          </button>

          <button
            @click="dismissForever"
            class="flex items-center gap-1.5 text-xs font-extrabold text-stone-500 hover:text-rose-600 hover:bg-rose-50 transition-colors py-2 px-3 rounded-xl border border-stone-200"
            title="Não exibir este tutorial automaticamente em próximos acessos"
          >
            <EyeOff class="w-3.5 h-3.5 text-stone-400 group-hover:text-rose-600" />
            <span>Não ver novamente</span>
          </button>
        </div>

        <div class="flex items-center gap-2.5 w-full sm:w-auto justify-end">
          <button
            v-if="currentStep > 0"
            @click="prevStep"
            class="px-4 py-2.5 rounded-xl border border-pastel-border text-xs font-bold text-stone-700 hover:bg-stone-50 transition-all"
          >
            Voltar
          </button>
          <button
            v-if="currentStep < steps.length - 1"
            @click="nextStep"
            class="flex-1 sm:flex-initial flex items-center justify-center gap-2 px-5 py-2.5 rounded-xl bg-brand-500 text-xs font-bold text-white shadow-md shadow-brand-500/20 hover:bg-brand-600 transition-all"
          >
            <span>Continuar</span>
            <ArrowRight class="w-4 h-4" />
          </button>
          <button
            v-else
            @click="finishOnboarding"
            class="flex-1 sm:flex-initial flex items-center justify-center gap-2 px-6 py-2.5 rounded-xl bg-emerald-600 text-xs font-bold text-white shadow-md shadow-emerald-600/20 hover:bg-emerald-700 transition-all"
          >
            <Check class="w-4 h-4" />
            <span>Começar a Usar</span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import JessAvatar2D from './JessAvatar2D.vue'
import {
  X,
  Sparkles,
  ArrowRight,
  Check,
  HelpCircle,
  Lightbulb,
  Users,
  UserCheck,
  Layers,
  Activity,
  MessageSquare,
  FileSpreadsheet,
  EyeOff
} from 'lucide-vue-next'

const props = defineProps({
  isOpen: {
    type: Boolean,
    default: false
  }
})

const emit = defineEmits(['close', 'finish'])
const router = useRouter()
const currentStep = ref(0)

const steps = [
  {
    title: 'Olá, sou a JESS!',
    subtitle: 'Sua copiloto de inteligência artificial pedagógica na Bússola',
    features: [
      {
        icon: Sparkles,
        title: 'Assistente 2D & IA',
        desc: 'Orientações sob medida para o DUA e criação colaborativa de rotinas pedagógicas.'
      },
      {
        icon: UserCheck,
        title: 'Foco no PEI',
        desc: 'Planos Educacionais Individualizados construídos com facilidade e precisão técnica.'
      },
      {
        icon: Activity,
        title: 'Adaptações Contínuas',
        desc: 'Registro rápido do que funcionou ou precisa de reajuste em sala de aula.'
      }
    ],
    tipTitle: 'Acesso Rápido Global',
    tipText: 'A qualquer momento você pode acionar o botão flutuante da JESS no canto inferior da tela para obter insights ou conversar.'
  },
  {
    title: 'Cadastros Inteligentes',
    subtitle: 'Gerencie turmas e perfis de estudantes com transição fluida para o PEI',
    features: [
      {
        icon: Users,
        title: 'Turmas Públicas & Privadas',
        desc: 'Importação automática de listas via .docx ou .pdf com detecção de campos.'
      },
      {
        icon: UserCheck,
        title: 'Cadastro Flexível de Alunos',
        desc: 'Inicie simples e expanda para o protocolo completo de PEI com um clique.'
      },
      {
        icon: Activity,
        title: 'Score de Adaptações',
        desc: 'Avalie com facilidade o nível de eficácia dos procedimentos aplicados.'
      }
    ],
    tipTitle: 'Transição Fluida',
    tipText: 'O estudante pode ser cadastrado avulso ou vinculado a uma turma. Ative o PEI quando for necessário detalhar habilidades e barreiras.'
  },
  {
    title: 'Planejar & Acompanhar',
    subtitle: 'Estruture o currículo e acompanhe a evolução com clareza',
    features: [
      {
        icon: Layers,
        title: '5 Tipos de Planejamento',
        desc: 'Anual, Bimestral/Trimestral, Mensal/Semanal, Diário/Plano de Aula e PEI com campos únicos.'
      },
      {
        icon: FileSpreadsheet,
        title: 'Modelos & Central GED',
        desc: 'Repositório para armazenar e consultar modelos em .docx e .pdf.'
      },
      {
        icon: MessageSquare,
        title: 'Fórum da Comunidade',
        desc: 'Espaço aberto para troca de práticas, dúvidas e relatos de sala de aula entre docentes e especialistas.'
      }
    ],
    tipTitle: 'Fórum Colaborativo',
    tipText: 'No menu Fórum, você pode publicar comentários com ou sem menção a estudantes para alinhar estratégias com a equipe escolar.'
  }
]

function nextStep() {
  if (currentStep.value < steps.length - 1) {
    currentStep.value++
  }
}

function prevStep() {
  if (currentStep.value > 0) {
    currentStep.value--
  }
}

function closeModal() {
  emit('close')
}

function finishOnboarding() {
  localStorage.setItem('bussola_onboarding_done', 'true')
  emit('finish')
  emit('close')
}

function dismissForever() {
  localStorage.setItem('bussola_onboarding_done', 'true')
  emit('finish')
  emit('close')
}

function sendToHelp() {
  localStorage.setItem('bussola_onboarding_sent_to_help', 'true')
  localStorage.setItem('bussola_onboarding_done', 'true')
  emit('close')
  router.push('/ajuda')
}
</script>
