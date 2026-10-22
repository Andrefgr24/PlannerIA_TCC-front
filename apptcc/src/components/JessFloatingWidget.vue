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
        class="w-[360px] sm:w-[420px] max-w-[calc(100vw-2rem)] rounded-3xl bg-white shadow-2xl border border-brand-200/90 overflow-hidden mb-3.5 flex flex-col max-h-[calc(100vh-7rem)]"
      >
        <!-- Cabeçalho com Contexto da Tela Atual -->
        <div class="p-4 bg-gradient-to-r from-brand-600 via-brand-500 to-amber-500 text-white flex items-center justify-between flex-shrink-0">
          <div class="flex items-center gap-3 min-w-0">
            <JessAvatar2D size="sm" badge />
            <div class="min-w-0">
              <div class="flex items-center gap-1.5">
                <span class="font-black text-sm tracking-tight">JESS</span>
                <span class="text-[9px] uppercase font-black px-1.5 py-0.2 rounded-full bg-white/25 text-white">IA Contextual</span>
              </div>
              <p class="text-[10.5px] text-amber-100 font-medium truncate">
                Tela atual: {{ currentScreenInfo.title }}
              </p>
            </div>
          </div>
          <div class="flex items-center gap-1">
            <button
              @click="goToChat"
              title="Abrir em Tela Cheia"
              class="px-2 py-1 rounded-lg bg-white/15 hover:bg-white/25 text-[10px] font-bold text-white transition-colors"
            >
              Expandir
            </button>
            <button
              @click="isOpen = false"
              class="p-1.5 rounded-full hover:bg-white/20 text-white transition-colors"
            >
              <X class="w-4 h-4" />
            </button>
          </div>
        </div>

        <!-- Abas do Widget Flutuante: Chat IA Contextual vs Atalhos Rápidos -->
        <div class="px-3 pt-2.5 pb-2 bg-pastel-sand/70 border-b border-pastel-border flex items-center gap-1.5 flex-shrink-0">
          <button
            @click="activeWidgetTab = 'chat'"
            :class="[
              'flex-1 py-1.5 px-3 rounded-xl text-xs font-bold transition-all flex items-center justify-center gap-1.5',
              activeWidgetTab === 'chat'
                ? 'bg-white text-brand-700 shadow-xs border border-brand-200'
                : 'text-stone-600 hover:text-stone-900'
            ]"
          >
            <MessageSquareText class="w-3.5 h-3.5" />
            <span>Conversar com a JESS</span>
          </button>
          <button
            @click="activeWidgetTab = 'shortcuts'"
            :class="[
              'flex-1 py-1.5 px-3 rounded-xl text-xs font-bold transition-all flex items-center justify-center gap-1.5',
              activeWidgetTab === 'shortcuts'
                ? 'bg-white text-brand-700 shadow-xs border border-brand-200'
                : 'text-stone-600 hover:text-stone-900'
            ]"
          >
            <Sparkles class="w-3.5 h-3.5" />
            <span>Atalhos & Guia</span>
          </button>
        </div>

        <!-- ABA 1: CHAT CONTEXTUAL EM TEMPO REAL COM GEMINI -->
        <div v-if="activeWidgetTab === 'chat'" class="flex flex-col flex-1 min-h-[340px] max-h-[430px] bg-pastel-surface/40">
          <!-- Banner de consciência da tela -->
          <div class="px-3.5 py-2 bg-brand-50/80 border-b border-brand-200/70 flex items-start gap-2">
            <Sparkles class="w-3.5 h-3.5 text-brand-600 flex-shrink-0 mt-0.5" />
            <p class="text-[10.5px] text-brand-900 leading-snug">
              <span class="font-bold">{{ currentScreenInfo.title }}:</span> {{ currentScreenInfo.hint }}
            </p>
          </div>

          <!-- Mensagens -->
          <div ref="widgetScrollRef" class="flex-1 overflow-y-auto p-3.5 space-y-3 select-text">
            <div
              v-for="msg in widgetMessages"
              :key="msg.id"
              :class="[
                'flex gap-2 max-w-[92%]',
                msg.sender === 'user' ? 'ml-auto flex-row-reverse' : ''
              ]"
            >
              <div v-if="msg.sender === 'jess'" class="flex-shrink-0 mt-0.5">
                <JessAvatar2D size="xs" />
              </div>
              <div
                :class="[
                  'p-3 rounded-2xl text-xs space-y-2 leading-relaxed shadow-xs',
                  msg.sender === 'user'
                    ? 'bg-brand-500 text-white rounded-tr-xs font-medium'
                    : 'bg-white text-stone-800 border border-pastel-border rounded-tl-xs'
                ]"
              >
                <p class="whitespace-pre-line">{{ msg.text }}</p>

                <div
                  v-if="msg.cardData && msg.cardData.points?.length"
                  class="p-2.5 rounded-xl bg-brand-50/90 border border-brand-200 text-stone-800 space-y-1.5 mt-1.5"
                >
                  <div class="flex items-center gap-1 text-brand-800">
                    <Sparkles class="w-3.5 h-3.5 text-brand-600" />
                    <span class="font-black text-[11px]">{{ msg.cardData.title }}</span>
                  </div>
                  <ul class="space-y-1 text-[10.5px] text-stone-700 pl-3.5 list-disc">
                    <li v-for="pt in msg.cardData.points" :key="pt">{{ pt }}</li>
                  </ul>
                </div>
              </div>
            </div>

            <div
              v-if="isSending"
              class="flex gap-2 items-center text-[11px] text-stone-500 bg-white px-3 py-2 rounded-2xl w-fit border border-pastel-border"
            >
              <JessAvatar2D size="xs" />
              <span class="animate-pulse font-medium">JESS está analisando o contexto...</span>
            </div>
          </div>

          <!-- Sugestões Rápidas da Tela Atual -->
          <div class="px-3 py-1.5 bg-white border-t border-pastel-border/60 flex items-center gap-1.5 overflow-x-auto">
            <button
              v-for="sug in currentScreenInfo.prompts"
              :key="sug"
              @click="sendQuickWidgetPrompt(sug)"
              class="px-2.5 py-1 rounded-full bg-pastel-surface hover:bg-brand-50 border border-pastel-border hover:border-brand-300 text-[10px] font-bold text-stone-700 hover:text-brand-700 whitespace-nowrap transition-colors flex-shrink-0"
            >
              {{ sug }}
            </button>
          </div>

          <!-- Input -->
          <form @submit.prevent="sendWidgetMessage" class="p-2.5 bg-white border-t border-pastel-border flex items-center gap-2">
            <input
              v-model="widgetInput"
              type="text"
              placeholder="Digite um código BNCC (ex: EF05CI02) ou dúvida desta tela..."
              class="flex-1 bg-pastel-surface border border-pastel-border px-3 py-2 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
            />
            <button
              type="submit"
              :disabled="!widgetInput.trim() || isSending"
              class="p-2 rounded-xl bg-brand-500 hover:bg-brand-600 disabled:opacity-50 text-white transition-all flex items-center justify-center"
            >
              <Send class="w-4 h-4" />
            </button>
          </form>
        </div>

        <!-- ABA 2: ATALHOS CONTEXTUAIS RÁPIDOS -->
        <div v-else class="p-4 space-y-2 bg-pastel-surface/40 overflow-y-auto">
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
                <span class="text-xs font-black text-stone-900 block">Abrir Chat Dedicado (/jess)</span>
                <span class="text-[10px] text-stone-500 block">Conversa em tela cheia e histórico lateral</span>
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
                <span class="text-xs font-black text-stone-900 block">Planejar (De Modelo ou Do Zero)</span>
                <span class="text-[10px] text-stone-500 block">Importar PDF/DOCX ou criar nos 5 tipos oficiais</span>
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
      @click="toggleWidget"
      :class="[
        'h-14 px-4 sm:px-5 rounded-2xl bg-gradient-to-r from-brand-600 via-brand-500 to-amber-500 text-white shadow-xl shadow-brand-500/30 hover:shadow-brand-500/50 hover:scale-105 active:scale-95 transition-all duration-300 flex items-center gap-3 border border-white/25 group cursor-pointer',
        isOpen ? 'ring-4 ring-brand-300/40' : ''
      ]"
    >
      <JessAvatar2D size="sm" badge />
      <div class="text-left">
        <div class="flex items-center gap-1.5">
          <span class="font-black text-sm tracking-tight leading-none text-white">JESS</span>
          <span class="text-[9px] uppercase font-black px-1.5 py-0.2 rounded bg-white/20 text-white leading-tight">IA 2D</span>
        </div>
        <span class="text-[10px] text-amber-100 font-medium">Copiloto &bull; {{ currentScreenInfo.shortName }}</span>
      </div>
    </button>
  </div>
</template>

<script setup>
import { ref, computed, nextTick } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import JessAvatar2D from './JessAvatar2D.vue'
import { iaApi } from '../services/api'
import {
  X,
  ChevronRight,
  MessageSquareText,
  UserPlus,
  Sparkles,
  HelpCircle,
  FolderArchive,
  Send
} from 'lucide-vue-next'

const emit = defineEmits(['open-onboarding'])
const router = useRouter()
const route = useRoute()

const isOpen = ref(false)
const activeWidgetTab = ref('chat')
const widgetConversationId = ref(null)
const widgetMessages = ref([])
const widgetInput = ref('')
const isSending = ref(false)
const widgetScrollRef = ref(null)

const screenMap = {
  '/dashboard': {
    shortName: 'Dashboard',
    title: 'Dashboard & KPIs Pedagógicos',
    hint: 'Posso explicar os indicadores de adaptação, resumir alertas ou decodificar códigos BNCC.',
    prompts: ['Como funcionam as métricas desta tela?', 'Quais alunos têm PEI ativo?', 'Decodificar EF05CI02']
  },
  '/turmas': {
    shortName: 'Gestão de Turmas',
    title: 'Gestão de Turmas',
    hint: 'Aqui você cria turmas, importa listas .docx/.pdf e acompanha a taxa de adaptação da turma.',
    prompts: ['Como importar alunos via arquivo?', 'Resumo dos alunos PEI do 5º Ano A', 'Decodificar EF05MA07']
  },
  '/estudantes': {
    shortName: 'Gestão de Alunos',
    title: 'Gestão de Alunos & Protocolos PEI',
    hint: 'Consulte fichas de alunos, barreiras, tecnologias assistivas, metas e avalie o Score de Adaptações.',
    prompts: ['Quais adaptações sugerir para o Lucas Gabriel?', 'Como funciona o Score de Adaptações?', 'Adaptações para Baixa Visão (Beatriz)']
  },
  '/cadastrar': {
    shortName: 'Cadastros',
    title: 'Central de Cadastros (Turma & Aluno/PEI)',
    hint: 'Cadastre turmas ou ative o switch Protocolo PEI para detalhar barreiras, metas e recursos assistivos.',
    prompts: ['Como preencher o Protocolo PEI de um aluno?', 'Exemplos de barreiras e tecnologias assistivas', 'Criar 3 metas PEI de Matemática']
  },
  '/planejar': {
    shortName: 'Planejar',
    title: 'Estúdio de Planejamento (Modelo ou Do Zero)',
    hint: 'Escolha planejar a partir de um modelo (.PDF/.DOCX) ou do zero nos 5 tipos oficiais e adapte para alunos PEI.',
    prompts: ['Decodificar EF05CI02', 'Decodificar EF01MA06', 'Como funcionam os 2 fluxos de planejamento?']
  },
  '/ged': {
    shortName: 'Central GED',
    title: 'Central GED & Materiais Acessíveis',
    hint: 'Repositório de provas adaptadas, pranchas de CAA e modelos vinculados aos estudantes.',
    prompts: ['Quais materiais existem na Central GED?', 'Como criar uma prancha de CAA?', 'Adaptação de prova para Dislexia']
  },
  '/forum': {
    shortName: 'Fórum da Comunidade',
    title: 'Fórum Aberto & Colaborativo',
    hint: 'Troca de práticas pedagógicas, relatos de sala de aula e dúvidas entre professores e especialistas.',
    prompts: ['Como redigir um relato inclusivo no fórum?', 'Estratégias de mediação compartilhada', 'Dúvidas sobre adaptação de atividades']
  },
  '/jess': {
    shortName: 'Chat JESS',
    title: 'Chat Dedicado da Copiloto JESS',
    hint: 'Você já está na tela dedicada da JESS! Envie códigos BNCC ou peça adaptações PEI.',
    prompts: ['Decodificar EI02CG01', 'Decodificar EM13LGG101']
  },
  '/ajuda': {
    shortName: 'Ajuda',
    title: 'Central de Ajuda & Tutoriais',
    hint: 'Guia interativo de todas as telas e diretrizes pedagógicas da Bússola.',
    prompts: ['Me dê um resumo de todas as telas da Bússola', 'O que é o Desenho Universal (DUA)?']
  }
}

const currentScreenInfo = computed(() => {
  const path = route.path || '/dashboard'
  if (path.startsWith('/planejar/estudio')) {
    return {
      shortName: 'Estúdio DUA',
      title: 'Estúdio de Sequência Didática por Momentos',
      hint: 'Gerencie momentos de aprendizagem, atividades, exercícios e adapte cada etapa para alunos com PEI.',
      prompts: ['Sugerir adaptações PEI para os momentos desta aula', 'Decodificar EF05CI02', 'Como usar a Biblioteca Lateral?']
    }
  }
  return screenMap[path] || screenMap['/dashboard']
})

async function ensureWidgetConversation() {
  if (widgetConversationId.value) return
  try {
    const list = await iaApi.listConversations()
    if (Array.isArray(list) && list.length > 0) {
      widgetConversationId.value = list[0].id
      const msgs = await iaApi.getMessages(widgetConversationId.value)
      widgetMessages.value = Array.isArray(msgs) ? msgs : []
    } else {
      const created = await iaApi.createConversation('Copiloto Contextual Bússola', 'DUA / BNCC / PEI')
      widgetConversationId.value = created.id
      const msgs = await iaApi.getMessages(created.id)
      widgetMessages.value = Array.isArray(msgs) ? msgs : []
    }
    scrollWidgetBottom()
  } catch (err) {
    console.error('Erro ao inicializar conversa no widget:', err)
  }
}

async function toggleWidget() {
  isOpen.value = !isOpen.value
  if (isOpen.value) {
    await ensureWidgetConversation()
  }
}

function sendQuickWidgetPrompt(promptText) {
  widgetInput.value = promptText
  sendWidgetMessage()
}

async function sendWidgetMessage() {
  const text = widgetInput.value.trim()
  if (!text || isSending.value) return
  widgetInput.value = ''

  await ensureWidgetConversation()

  widgetMessages.value.push({
    id: 'usr-' + Date.now(),
    sender: 'user',
    text
  })
  scrollWidgetBottom()
  isSending.value = true

  try {
    const reply = await iaApi.sendMessage(widgetConversationId.value, text, {
      routePath: route.path,
      routeName: String(route.name || ''),
      screenTitle: currentScreenInfo.value.title,
      activeEntity: currentScreenInfo.value.hint
    })
    if (reply && reply.text) {
      widgetMessages.value.push({
        id: reply.id || ('jess-' + Date.now()),
        sender: 'jess',
        text: reply.text,
        cardData: reply.cardData
      })
    }
  } catch (err) {
    widgetMessages.value.push({
      id: 'err-' + Date.now(),
      sender: 'jess',
      text: 'Não foi possível conectar à JESS neste instante. Verifique se o servidor backend está em execução.'
    })
  } finally {
    isSending.value = false
    scrollWidgetBottom()
  }
}

function scrollWidgetBottom() {
  nextTick(() => {
    if (widgetScrollRef.value) {
      widgetScrollRef.value.scrollTop = widgetScrollRef.value.scrollHeight
    }
  })
}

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
