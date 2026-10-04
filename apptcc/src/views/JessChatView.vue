<template>
  <div class="h-[calc(100vh-6.5rem)] flex bg-white rounded-3xl border border-pastel-border shadow-soft overflow-hidden">
    <div class="w-80 bg-pastel-surface/60 border-r border-pastel-border flex flex-col justify-between flex-shrink-0">
      <div class="p-4 space-y-3">
        <button
          @click="startNewConversation"
          class="w-full flex items-center justify-center gap-2 py-2.5 px-4 rounded-xl bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold shadow-sm shadow-brand-500/20 transition-all"
        >
          <Plus class="w-4 h-4" />
          <span>Nova Conversa com JESS</span>
        </button>

        <div class="relative">
          <Search class="w-3.5 h-3.5 text-stone-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            v-model="searchChatQuery"
            type="text"
            placeholder="Buscar histórico de conversas..."
            class="w-full bg-white border border-pastel-border pl-8 pr-3 py-1.5 rounded-xl text-xs text-stone-700 focus:outline-none focus:border-brand-500 placeholder:text-stone-400"
          />
        </div>

        <div class="space-y-1 pt-1 max-h-[calc(100vh-18rem)] overflow-y-auto pr-1">
          <div
            v-for="conv in filteredConversations"
            :key="conv.id"
            @click="activeConversationId = conv.id"
            :class="[
              'p-3 rounded-xl cursor-pointer transition-all border text-left space-y-1',
              activeConversationId === conv.id
                ? 'bg-white border-brand-300 shadow-soft'
                : 'border-transparent hover:bg-white/80 hover:border-pastel-border'
            ]"
          >
            <div class="flex items-center justify-between">
              <span class="text-[10px] font-bold text-brand-700 uppercase tracking-wider">{{ conv.category }}</span>
              <span class="text-[10px] text-stone-400">{{ conv.time }}</span>
            </div>
            <h4 class="text-xs font-black text-stone-900 truncate">{{ conv.title }}</h4>
            <p class="text-[11px] text-stone-500 truncate">{{ conv.lastMessage }}</p>
          </div>
        </div>
      </div>

      <div class="p-4 border-t border-pastel-border bg-white flex items-center gap-3">
        <JessAvatar2D size="sm" badge />
        <div class="min-w-0 flex-1">
          <h5 class="text-xs font-black text-stone-800 truncate">JESS Copiloto IA</h5>
          <p class="text-[10.5px] text-emerald-600 font-bold flex items-center gap-1">
            <span class="w-1.5 h-1.5 rounded-full bg-emerald-500"></span>
            <span>Rota Pedagógica Ativa</span>
          </p>
        </div>
      </div>
    </div>

    <div class="flex-1 flex flex-col min-w-0 bg-pastel-surface/30">
      <div class="h-16 px-6 bg-white border-b border-pastel-border flex items-center justify-between flex-shrink-0">
        <div class="flex items-center gap-3">
          <JessAvatar2D size="md" badge />
          <div>
            <div class="flex items-center gap-2">
              <h3 class="text-sm font-black text-stone-900">{{ currentConversation?.title || 'Chat com a JESS' }}</h3>
              <span class="text-[10px] uppercase font-bold px-2 py-0.5 rounded-full bg-brand-100 text-brand-700">
                Copiloto Pedagógica
              </span>
            </div>
            <p class="text-[11px] text-stone-500">
              Traçando rotas DUA personalizadas e adaptações para o PEI
            </p>
          </div>
        </div>

        <button
          @click="clearCurrentChat"
          class="px-3 py-1.5 rounded-xl border border-pastel-border hover:bg-stone-50 text-stone-600 text-xs font-bold transition-colors"
        >
          Limpar Chat
        </button>
      </div>

      <div ref="chatScrollRef" class="flex-1 overflow-y-auto p-6 space-y-4">
        <div
          v-for="msg in currentMessages"
          :key="msg.id"
          :class="[
            'flex gap-3 max-w-[85%]',
            msg.sender === 'user' ? 'ml-auto flex-row-reverse' : ''
          ]"
        >
          <div
            v-if="msg.sender === 'jess'"
            class="flex-shrink-0 mt-0.5"
          >
            <JessAvatar2D size="sm" />
          </div>
          <div
            v-else
            class="w-8 h-8 rounded-full bg-brand-100 border border-brand-200 flex items-center justify-center font-bold text-xs text-brand-800 flex-shrink-0 mt-0.5"
          >
            KA
          </div>

          <div
            :class="[
              'p-4 rounded-2xl text-xs space-y-2.5 leading-relaxed shadow-soft',
              msg.sender === 'user'
                ? 'bg-brand-500 text-white rounded-tr-xs font-medium'
                : 'bg-white text-stone-800 border border-pastel-border rounded-tl-xs'
            ]"
          >
            <p class="whitespace-pre-line">{{ msg.text }}</p>

            <div
              v-if="msg.cardData"
              class="p-3.5 rounded-xl bg-brand-50/80 border border-brand-200 text-stone-800 space-y-2 mt-2"
            >
              <div class="flex items-center gap-1.5 text-brand-800">
                <Sparkles class="w-4 h-4 text-brand-600" />
                <span class="font-black text-xs">{{ msg.cardData.title }}</span>
              </div>
              <ul class="space-y-1 text-[11px] text-stone-700 pl-4 list-disc">
                <li v-for="point in msg.cardData.points" :key="point">
                  {{ point }}
                </li>
              </ul>
              <div class="pt-2 flex gap-2">
                <router-link
                  to="/planejar"
                  class="px-3 py-1 rounded-lg bg-brand-500 hover:bg-brand-600 text-white text-[10.5px] font-bold shadow-xs transition-colors"
                >
                  Inserir no Planejamento
                </router-link>
                <router-link
                  to="/cadastrar"
                  class="px-3 py-1 rounded-lg bg-white border border-brand-300 text-brand-800 hover:bg-brand-50 text-[10.5px] font-bold transition-colors"
                >
                  Vincular ao PEI
                </router-link>
              </div>
            </div>
          </div>
        </div>

        <div v-if="isThinking" class="flex gap-3 items-center text-xs text-stone-400 bg-white px-4 py-2.5 rounded-2xl w-fit border border-pastel-border shadow-xs">
          <JessAvatar2D size="xs" />
          <span class="font-medium animate-pulse">JESS está estruturando uma resposta adaptativa...</span>
        </div>
      </div>

      <div class="p-4 bg-white border-t border-pastel-border space-y-3">
        <div class="flex items-center gap-2 overflow-x-auto pb-1">
          <button
            v-for="suggestion in promptSuggestions"
            :key="suggestion"
            @click="sendQuickPrompt(suggestion)"
            class="px-3 py-1 rounded-full bg-pastel-surface hover:bg-brand-50 border border-pastel-border hover:border-brand-300 text-[11px] font-bold text-stone-700 hover:text-brand-700 whitespace-nowrap transition-colors flex items-center gap-1.5"
          >
            <Sparkles class="w-3 h-3 text-brand-500" />
            <span>{{ suggestion }}</span>
          </button>
        </div>

        <form @submit.prevent="sendMessage" class="flex items-center gap-2">
          <input
            v-model="inputQuery"
            type="text"
            placeholder="Pergunte à JESS sobre estratégias DUA, adaptação de atividades ou diretrizes do PEI..."
            class="flex-1 bg-pastel-surface border border-pastel-border px-4 py-2.5 rounded-2xl text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
          />
          <button
            type="submit"
            :disabled="!inputQuery.trim() || isThinking"
            class="px-5 py-2.5 bg-brand-500 hover:bg-brand-600 disabled:opacity-50 text-white text-xs font-bold rounded-2xl shadow-sm transition-all flex items-center gap-1.5"
          >
            <Send class="w-4 h-4" />
            <span>Enviar</span>
          </button>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, nextTick } from 'vue'
import JessAvatar2D from '../components/JessAvatar2D.vue'
import {
  Plus,
  Search,
  Send,
  Sparkles
} from 'lucide-vue-next'

const searchChatQuery = ref('')
const activeConversationId = ref('conv-1')
const inputQuery = ref('')
const isThinking = ref(false)
const chatScrollRef = ref(null)

const conversations = ref([
  {
    id: 'conv-1',
    title: 'Adaptação de Frações - Beatriz',
    category: 'Baixa Visão',
    time: 'Hoje, 10:20',
    lastMessage: 'Utilizar círculos de frações em alto contraste...'
  },
  {
    id: 'conv-2',
    title: 'Rotina Sensorial e Time Timer - Lucas',
    category: 'TEA Nível 1',
    time: 'Ontem',
    lastMessage: 'A divisão em blocos de 20 minutos reduziu a sobrecarga...'
  },
  {
    id: 'conv-3',
    title: 'Planejamento Semanal Ciências 5º A',
    category: 'DUA Coletivo',
    time: '12/03',
    lastMessage: 'Sequência com 3 momentos DUA estruturada...'
  },
  {
    id: 'conv-4',
    title: 'Avaliação em Duplas - Turma 6º B',
    category: 'Metodologia Ativa',
    time: '08/03',
    lastMessage: 'Critérios formativos acordados com a coordenação.'
  }
])

const messagesMap = ref({
  'conv-1': [
    {
      id: 'm1',
      sender: 'jess',
      text: 'Olá, Profa. Kero! Estou analisando o PEI da Beatriz Vasconcelos (Baixa Visão). Em que posso te guiar hoje para a aula de frações?'
    },
    {
      id: 'm2',
      sender: 'user',
      text: 'Gostaria de sugestões para adaptar a introdução ao conceito de frações equivalentes.'
    },
    {
      id: 'm3',
      sender: 'jess',
      text: 'Perfeito! Para garantir acessibilidade sem descaracterizar o objetivo da BNCC (EF05MA07), sugiro uma abordagem multimodal:',
      cardData: {
        title: 'Proposta DUA para Frações - Baixa Visão',
        points: [
          'Representação Tátil: Círculos fracionários com ranhuras em relevo ou peças emborrachadas.',
          'Alto Contraste: Fichas com fundo azul marinho escuro e números em amarelo ouro (tamanho mínimo 24pt).',
          'Mediação em Dupla: Colega leitor para apoiar na identificação dos enunciados gráficos.',
          'Expressão: Permitir que a Beatriz explique verbalmente a equivalência utilizando o material concreto.'
        ]
      }
    }
  ],
  'conv-2': [
    {
      id: 'm4',
      sender: 'jess',
      text: 'Aqui está o histórico do atendimento ao Lucas Gabriel. Como podemos calibrar as transições de aula esta semana?'
    }
  ],
  'conv-3': [
    {
      id: 'm5',
      sender: 'jess',
      text: 'Planejamento semanal de Ciências para o 5º Ano A. As diretrizes do DUA estão integradas com foco em sustentabilidade.'
    }
  ],
  'conv-4': [
    {
      id: 'm6',
      sender: 'jess',
      text: 'Registros de avaliação formativa colaborativa da Turma 6º Ano B arquivados e disponíveis para consulta.'
    }
  ]
})

const promptSuggestions = [
  'Como adaptar avaliação para aluno com dislexia?',
  'Sugerir rotina sensorial para momento de agitação',
  'Criar 3 metas para PEI de matemática',
  'Estratégias DUA para leitura em voz alta'
]

const filteredConversations = computed(() => {
  if (!searchChatQuery.value.trim()) return conversations.value
  return conversations.value.filter(c =>
    c.title.toLowerCase().includes(searchChatQuery.value.toLowerCase()) ||
    c.category.toLowerCase().includes(searchChatQuery.value.toLowerCase())
  )
})

const currentConversation = computed(() => {
  return conversations.value.find(c => c.id === activeConversationId.value)
})

const currentMessages = computed(() => {
  return messagesMap.value[activeConversationId.value] || []
})

function startNewConversation() {
  const newId = 'conv-' + Date.now()
  conversations.value.unshift({
    id: newId,
    title: 'Nova Consulta Pedagógica',
    category: 'DUA / PEI',
    time: 'Agora',
    lastMessage: 'Conversa iniciada com a assistente JESS...'
  })
  messagesMap.value[newId] = [
    {
      id: 'msg-' + Date.now(),
      sender: 'jess',
      text: 'Olá, Profa. Kero! Sou a JESS, sua assistente pedagógica 2D. Em qual turma, planejamento ou estudante posso te guiar agora?'
    }
  ]
  activeConversationId.value = newId
}

function clearCurrentChat() {
  if (!activeConversationId.value) return
  messagesMap.value[activeConversationId.value] = [
    {
      id: 'msg-' + Date.now(),
      sender: 'jess',
      text: 'Conversa reiniciada. Como posso te auxiliar no seu planejamento?'
    }
  ]
}

function sendQuickPrompt(promptText) {
  inputQuery.value = promptText
  sendMessage()
}

function sendMessage() {
  if (!inputQuery.value.trim()) return
  const text = inputQuery.value
  inputQuery.value = ''

  if (!messagesMap.value[activeConversationId.value]) {
    messagesMap.value[activeConversationId.value] = []
  }

  messagesMap.value[activeConversationId.value].push({
    id: 'usr-' + Date.now(),
    sender: 'user',
    text
  })

  scrollBottom()
  isThinking.value = true

  setTimeout(() => {
    isThinking.value = false
    messagesMap.value[activeConversationId.value].push({
      id: 'jess-' + Date.now(),
      sender: 'jess',
      text: `Excelente reflexão pedagógica sobre "${text}". Com base nos princípios do Desenho Universal para a Aprendizagem (DUA) e no currículo adaptativo da Bússola:`,
      cardData: {
        title: 'Recomendação de Prática Inclusiva',
        points: [
          'Princípio de Engajamento: Ofereça opções de escolha autônoma de ferramentas.',
          'Princípio de Representação: Use recursos multimodais (áudio, visual e tátil).',
          'Princípio de Ação e Expressão: Valide múltiplos formatos de entrega e avaliações com apoio.'
        ]
      }
    })
    scrollBottom()
  }, 1000)
}

function scrollBottom() {
  nextTick(() => {
    if (chatScrollRef.value) {
      chatScrollRef.value.scrollTop = chatScrollRef.value.scrollHeight
    }
  })
}
</script>
