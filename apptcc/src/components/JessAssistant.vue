<template>
  <div class="fixed bottom-6 right-6 z-40 flex flex-col items-end pointer-events-auto">
    <transition name="slide-up">
      <div
        v-if="isOpen"
        class="w-[420px] max-w-[calc(100vw-2rem)] h-[560px] max-h-[calc(100vh-6rem)] bg-white rounded-3xl border border-pastel-border shadow-2xl flex flex-col overflow-hidden mb-4 border-brand-200/80 animate-in fade-in zoom-in-95 duration-200"
      >
        <div class="p-4 bg-gradient-to-r from-brand-500 via-orange-500 to-amber-500 text-white flex items-center justify-between flex-shrink-0 shadow-sm">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-2xl bg-white/20 backdrop-blur-md flex items-center justify-center border border-white/30 text-white shadow-inner p-1.5">
              <img src="/logo-bussola-icon.png" alt="Bússola" class="w-full h-full object-contain drop-shadow animate-spin-slow" />
            </div>
            <div>
              <div class="flex items-center gap-1.5">
                <h3 class="font-extrabold text-sm tracking-tight">JESS</h3>
                <span class="text-[9px] uppercase font-bold tracking-wider px-1.5 py-0.2 rounded-full bg-white/20 text-white">IA PEI</span>
              </div>
              <p class="text-[11px] text-brand-100 flex items-center gap-1">
                <span class="w-1.5 h-1.5 rounded-full bg-emerald-300 animate-pulse"></span>
                <span>Assistente Pedagógica Ativa</span>
              </p>
            </div>
          </div>

          <button
            @click="isOpen = false"
            class="p-1.5 rounded-xl text-white/80 hover:text-white hover:bg-white/10 transition-colors"
          >
            <X class="w-5 h-5" />
          </button>
        </div>

        <div class="p-2.5 bg-pastel-sand/60 border-b border-pastel-border/80 flex items-center gap-1.5 overflow-x-auto no-scrollbar flex-shrink-0">
          <button
            v-for="cmd in quickCommands"
            :key="cmd.label"
            @click="executeQuickCommand(cmd)"
            class="px-2.5 py-1 rounded-lg bg-white hover:bg-brand-50 border border-pastel-border hover:border-brand-300 text-[11px] font-bold text-stone-700 hover:text-brand-700 transition-all flex items-center gap-1.5 flex-shrink-0 shadow-2xs"
          >
            <component :is="cmd.icon" class="w-3 h-3 text-brand-500" />
            <span>{{ cmd.label }}</span>
          </button>
        </div>

        <div ref="chatContainer" class="flex-1 overflow-y-auto p-4 space-y-3.5 bg-pastel-surface/40">
          <div
            v-for="msg in chatMessages"
            :key="msg.id"
            :class="['flex gap-2.5 max-w-[90%]', msg.sender === 'user' ? 'ml-auto flex-row-reverse' : '']"
          >
            <div
              v-if="msg.sender === 'jess'"
              class="w-7 h-7 rounded-xl bg-white border border-brand-200 text-white flex items-center justify-center flex-shrink-0 shadow-xs p-1"
            >
              <img src="/logo-bussola-icon.png" alt="Bússola" class="w-full h-full object-contain" />
            </div>

            <div
              :class="[
                'p-3.5 rounded-2xl text-xs space-y-2 leading-relaxed',
                msg.sender === 'user'
                  ? 'bg-brand-500 text-white rounded-br-xs shadow-sm font-medium'
                  : 'bg-white text-stone-800 rounded-bl-xs border border-pastel-border shadow-soft'
              ]"
            >
              <p class="whitespace-pre-line">{{ msg.text }}</p>

              <div v-if="msg.actionButtons?.length" class="pt-2 border-t border-stone-100 flex flex-col gap-1.5">
                <button
                  v-for="btn in msg.actionButtons"
                  :key="btn.label"
                  @click="handleMessageAction(btn)"
                  class="w-full px-3 py-1.5 bg-brand-50 hover:bg-brand-500 hover:text-white text-brand-800 font-bold rounded-xl text-[11px] transition-all flex items-center justify-between group border border-brand-200/60"
                >
                  <span class="flex items-center gap-1.5">
                    <Sparkles class="w-3 h-3 text-brand-600 group-hover:text-white" />
                    <span>{{ btn.label }}</span>
                  </span>
                  <ChevronRight class="w-3.5 h-3.5 opacity-60 group-hover:opacity-100 group-hover:translate-x-0.5 transition-transform" />
                </button>
              </div>
            </div>
          </div>

          <div v-if="isTyping" class="flex gap-2 items-center text-xs text-stone-400 bg-white px-3 py-2 rounded-xl w-fit border border-pastel-border">
            <img src="/logo-bussola-icon.png" alt="Bússola" class="w-3.5 h-3.5 object-contain animate-spin" />
            <span>JESS está organizando sua resposta...</span>
          </div>
        </div>

        <div class="p-3 bg-white border-t border-pastel-border flex items-center gap-2 flex-shrink-0">
          <input
            v-model="inputQuery"
            @keyup.enter="sendMessage"
            type="text"
            placeholder="Peça para criar PEI, cadastrar aluno ou tirar dúvidas..."
            class="flex-1 bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2.5 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
          />
          <button
            @click="sendMessage"
            :disabled="!inputQuery.trim()"
            class="p-2.5 bg-brand-500 hover:bg-brand-600 disabled:opacity-40 active:scale-95 text-white rounded-xl shadow-sm transition-all flex items-center justify-center"
          >
            <Send class="w-4 h-4" />
          </button>
        </div>
      </div>
    </transition>

    <button
      @click="isOpen = !isOpen"
      :class="[
        'h-14 px-5 rounded-2xl bg-gradient-to-r from-brand-500 via-orange-500 to-amber-500 text-white shadow-xl shadow-brand-500/30 hover:shadow-brand-500/50 hover:scale-105 active:scale-95 transition-all duration-300 flex items-center gap-3 group border border-white/20',
        isOpen ? 'ring-4 ring-brand-300/40' : ''
      ]"
    >
      <div class="relative">
        <img
          src="/logo-bussola-icon.png"
          alt="Bússola"
          class="w-7 h-7 object-contain drop-shadow group-hover:scale-110 transition-transform"
        />
        <span class="absolute -top-1 -right-1 w-2.5 h-2.5 bg-emerald-400 border-2 border-brand-600 rounded-full"></span>
      </div>
      <div class="text-left hidden sm:block">
        <div class="flex items-center gap-1.5">
          <span class="font-black text-sm tracking-tight leading-none">JESS</span>
          <span class="text-[9px] uppercase font-extrabold px-1.5 py-0.2 rounded bg-white/20 text-white leading-tight">IA</span>
        </div>
        <span class="text-[10px] text-brand-100 font-medium">Assistente & Comandos</span>
      </div>
    </button>
  </div>
</template>

<script setup>
import { ref, nextTick } from 'vue'
import {
  Compass,
  X,
  Send,
  Sparkles,
  ChevronRight,
  UserPlus,
  Layers,
  Users,
  FolderArchive
} from 'lucide-vue-next'

const emit = defineEmits([
  'navigate',
  'open-student-modal',
  'trigger-new-plan',
  'open-context-drawer'
])

const isOpen = ref(false)
const inputQuery = ref('')
const isTyping = ref(false)
const chatContainer = ref(null)

const quickCommands = [
  { label: 'Cadastrar Aluno', icon: UserPlus, action: 'student' },
  { label: 'Criar Plano DUA', icon: Layers, action: 'plan' },
  { label: 'Ver Turmas', icon: Users, action: 'classes' },
  { label: 'Central GED', icon: FolderArchive, action: 'ged' }
]

const chatMessages = ref([
  {
    id: 1,
    sender: 'jess',
    text: 'Olá, Profa. Kero! Sou a JESS, sua assistente pedagógica na Bússola — guiando sua jornada de planejamento!\n\nPosso criar PEIs individualizados, propor momentos DUA adaptados à BNCC e sugerir recursos da Central GED.\n\nO que você gostaria de orientar agora?',
    actionButtons: [
      { label: 'Cadastrar Novo Estudante com PEI', action: 'open-student-modal', view: 'students' },
      { label: 'Montar Planejamento com Momentos DUA', action: 'trigger-new-plan', view: 'planning' },
      { label: 'Consultar Modelos da Central GED', action: 'navigate', view: 'ged' }
    ]
  }
])

function scrollChatToBottom() {
  nextTick(() => {
    if (chatContainer.value) {
      chatContainer.value.scrollTop = chatContainer.value.scrollHeight
    }
  })
}

function handleMessageAction(btn) {
  if (btn.view) {
    emit('navigate', btn.view)
  }
  if (btn.action === 'open-student-modal') {
    emit('open-student-modal')
  } else if (btn.action === 'trigger-new-plan') {
    emit('trigger-new-plan')
  }
}

function executeQuickCommand(cmd) {
  if (cmd.action === 'student') {
    inputQuery.value = 'Quero cadastrar um novo estudante com PEI'
    sendMessage()
  } else if (cmd.action === 'plan') {
    inputQuery.value = 'Quero criar uma sequência didática adaptada'
    sendMessage()
  } else if (cmd.action === 'classes') {
    emit('navigate', 'classes')
    chatMessages.value.push({
      id: Date.now(),
      sender: 'jess',
      text: 'Naveguei para a visão de Turmas! Lá você pode verificar os índices de adaptação e a equipe docente responsável.'
    })
    scrollChatToBottom()
  } else if (cmd.action === 'ged') {
    emit('navigate', 'ged')
    chatMessages.value.push({
      id: Date.now(),
      sender: 'jess',
      text: 'Abrindo a Central GED com modelos de provas adaptadas, pranchas CAA e matrizes DUA.'
    })
    scrollChatToBottom()
  }
}

function sendMessage() {
  const text = inputQuery.value.trim()
  if (!text) return

  chatMessages.value.push({
    id: Date.now(),
    sender: 'user',
    text
  })
  inputQuery.value = ''
  scrollChatToBottom()

  isTyping.value = true

  setTimeout(() => {
    isTyping.value = false
    processAssistantResponse(text)
  }, 600)
}

function processAssistantResponse(query) {
  const q = query.toLowerCase()
  let reply = ''
  let buttons = []

  if (q.includes('aluno') || q.includes('cadastr') || q.includes('estudante')) {
    reply = 'Perfeito! Já preparei a ficha cadastral com o switch de ativação do PEI e os campos de diagnósticos clínicos e acessibilidade.'
    buttons = [
      { label: 'Abrir Formulário de Cadastro Agora', action: 'open-student-modal', view: 'students' }
    ]
    emit('navigate', 'students')
    emit('open-student-modal')
  } else if (q.includes('pei') || q.includes('adapta') || q.includes('plano') || q.includes('dua')) {
    reply = 'Excelente! Posso estruturar sua sequência didática nos 5 momentos de aprendizagem (Acolhida, Introdução, Prática, Exercício e Fechamento) com diretrizes do DUA.'
    buttons = [
      { label: 'Abrir Estúdio de Planejamentos', action: 'trigger-new-plan', view: 'planning' },
      { label: 'Abrir Biblioteca Contextual de Recursos', action: 'open-context-drawer', view: 'planning' }
    ]
  } else if (q.includes('ged') || q.includes('material') || q.includes('template') || q.includes('prova')) {
    reply = 'Na Central GED temos pranchas de CAA, avaliações com alto contraste e rotinas em pictogramas prontas para download.'
    buttons = [
      { label: 'Acessar Central GED', action: 'navigate', view: 'ged' }
    ]
  } else if (q.includes('turma') || q.includes('5a') || q.includes('kpi')) {
    reply = 'A turma do 5º Ano A possui 26 estudantes, sendo 3 com PEI ativo (Lucas: TEA, Beatriz: Baixa Visão e Enzo: TDAH). O índice de adaptação atual é de 94%.'
    buttons = [
      { label: 'Ver Gestão Coletiva de Turmas', action: 'navigate', view: 'classes' }
    ]
  } else {
    reply = `Compreendi seu pedido sobre "${query}". Estou pronta para aplicar as diretrizes de acessibilidade e coordenar as ações necessárias na plataforma.`
    buttons = [
      { label: 'Ir para Alunos (PEI)', action: 'navigate', view: 'students' },
      { label: 'Ir para Planejamentos', action: 'navigate', view: 'planning' }
    ]
  }

  chatMessages.value.push({
    id: Date.now() + 1,
    sender: 'jess',
    text: reply,
    actionButtons: buttons
  })
  scrollChatToBottom()
}
</script>

<style scoped>
.animate-spin-slow {
  animation: spin 18s linear infinite;
}

@keyframes spin {
  from {
    transform: rotate(0deg);
  }
  to {
    transform: rotate(360deg);
  }
}

.no-scrollbar::-webkit-scrollbar {
  display: none;
}
.no-scrollbar {
  -ms-overflow-style: none;
  scrollbar-width: none;
}

.slide-up-enter-active,
.slide-up-leave-active {
  transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
}

.slide-up-enter-from,
.slide-up-leave-to {
  opacity: 0;
  transform: translateY(20px) scale(0.96);
}
</style>
