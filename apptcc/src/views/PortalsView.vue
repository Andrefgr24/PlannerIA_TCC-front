<template>
  <div class="space-y-6">
    <!-- Cabeçalho Principal do Fórum -->
    <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft flex flex-col md:flex-row md:items-center justify-between gap-4">
      <div>
        <div class="flex items-center gap-2">
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Fórum da Comunidade Pedagógica</h2>
          <span class="text-xs font-bold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-800 border border-brand-200">
            Aberto & Colaborativo
          </span>
        </div>
        <p class="text-xs text-pastel-muted mt-1 leading-relaxed">
          Espaço leve e aberto para troca de experiências, relatos de sala de aula, dúvidas didáticas e alinhamento pedagógico entre docentes e especialistas.
        </p>
      </div>

      <button
        @click="openNewCommentModal"
        class="px-4 py-2.5 bg-brand-600 hover:bg-brand-700 active:scale-95 text-white font-bold text-xs rounded-xl shadow-md shadow-brand-600/20 transition-all flex items-center justify-center gap-2 cursor-pointer flex-shrink-0"
      >
        <Plus class="w-4 h-4" />
        <span>Novo Comentário</span>
      </button>
    </div>

    <!-- Barra de Estatísticas Rápidas e Busca -->
    <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
      <div class="bg-white p-3.5 rounded-xl border border-pastel-border shadow-soft flex items-center gap-3">
        <div class="w-9 h-9 rounded-xl bg-brand-50 text-brand-700 flex items-center justify-center font-black">
          <MessageSquare class="w-4 h-4" />
        </div>
        <div>
          <span class="text-[10.5px] font-bold uppercase tracking-wider text-stone-400 block">Total no Fórum</span>
          <span class="text-base font-black text-stone-900">{{ threads.length }} Discussões</span>
        </div>
      </div>

      <div class="bg-white p-3.5 rounded-xl border border-pastel-border shadow-soft flex items-center gap-3">
        <div class="w-9 h-9 rounded-xl bg-amber-50 text-amber-700 flex items-center justify-center font-black">
          <UserCheck class="w-4 h-4" />
        </div>
        <div>
          <span class="text-[10.5px] font-bold uppercase tracking-wider text-stone-400 block">Estudantes Mencionados</span>
          <span class="text-base font-black text-stone-900">{{ threadsWithStudentCount }} Comentários</span>
        </div>
      </div>

      <div class="bg-white p-3.5 rounded-xl border border-pastel-border shadow-soft flex items-center gap-3">
        <div class="w-9 h-9 rounded-xl bg-emerald-50 text-emerald-700 flex items-center justify-center font-black">
          <Users class="w-4 h-4" />
        </div>
        <div>
          <span class="text-[10.5px] font-bold uppercase tracking-wider text-stone-400 block">Discussões Gerais</span>
          <span class="text-base font-black text-stone-900">{{ threadsGeneralCount }} Comentários</span>
        </div>
      </div>
    </div>

    <!-- Barra de Filtros e Busca -->
    <div class="bg-white p-4 rounded-2xl border border-pastel-border shadow-soft flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-3">
      <div class="relative flex-1">
        <Search class="w-4 h-4 text-stone-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
        <input
          v-model="searchQuery"
          type="text"
          placeholder="Buscar no fórum por título, comentário ou estudante mencionado..."
          class="w-full bg-pastel-surface border border-pastel-border pl-10 pr-4 py-2 rounded-xl text-xs font-medium text-stone-800 focus:outline-none focus:border-brand-500"
        />
      </div>

      <div class="flex items-center gap-1.5 overflow-x-auto pb-1 sm:pb-0">
        <button
          v-for="filter in ['todos', 'com-aluno', 'gerais']"
          :key="filter"
          @click="activeFilter = filter"
          :class="[
            'px-3 py-1.5 rounded-xl text-xs font-bold transition-all whitespace-nowrap cursor-pointer',
            activeFilter === filter
              ? 'bg-brand-600 text-white shadow-xs'
              : 'bg-pastel-surface text-stone-600 hover:bg-stone-100 border border-pastel-border'
          ]"
        >
          {{ filter === 'todos' ? 'Todos' : filter === 'com-aluno' ? 'Estudante Mencionado' : 'Discussões Gerais' }}
        </button>
      </div>
    </div>

    <!-- Corpo do Fórum: Lista de Discussões + Detalhes & Respostas -->
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <!-- Coluna da Esquerda: Feed de Comentários -->
      <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-3">
        <div class="flex items-center justify-between border-b border-pastel-border/70 pb-3">
          <div class="flex items-center gap-2">
            <h3 class="text-xs font-black uppercase tracking-wider text-stone-700">Comentários Publicados</h3>
            <span class="text-xs font-bold text-brand-700 bg-brand-50 px-2 py-0.5 rounded-full border border-brand-200">
              {{ filteredThreads.length }}
            </span>
          </div>
          <span class="text-[11px] text-pastel-muted">Ordem cronológica</span>
        </div>

        <div v-if="isLoadingThreads" class="text-center py-12 text-xs font-bold text-stone-400">
          Carregando conversas do fórum...
        </div>

        <div v-else-if="filteredThreads.length > 0" class="space-y-2.5 max-h-[620px] overflow-y-auto pr-1">
          <div
            v-for="thread in filteredThreads"
            :key="thread.id"
            @click="selectedThread = thread"
            :class="[
              'p-4 rounded-xl border transition-all cursor-pointer space-y-2',
              selectedThread?.id === thread.id
                ? 'bg-amber-50/70 border-brand-400 shadow-sm ring-1 ring-brand-300'
                : 'bg-white border-pastel-border hover:border-brand-200 hover:bg-pastel-surface/40'
            ]"
          >
            <div class="flex items-center justify-between gap-2">
              <span
                v-if="hasStudentMention(thread)"
                class="text-[10px] font-extrabold text-amber-800 bg-amber-100 border border-amber-200 px-2 py-0.5 rounded-full truncate max-w-[170px] flex items-center gap-1"
              >
                <UserCheck class="w-3 h-3" />
                <span>{{ thread.studentName || thread.studentContext }}</span>
              </span>
              <span
                v-else
                class="text-[10px] font-bold text-stone-600 bg-stone-100 border border-stone-200 px-2 py-0.5 rounded-full flex items-center gap-1"
              >
                <Users class="w-3 h-3" />
                <span>Discussão Geral</span>
              </span>

              <span class="text-[10px] text-stone-400 whitespace-nowrap">{{ thread.date }}</span>
            </div>

            <h4 class="text-xs font-bold text-stone-900 leading-snug">
              {{ thread.title }}
            </h4>

            <p class="text-[11px] text-stone-600 line-clamp-2 leading-relaxed">
              {{ getFirstMessage(thread) }}
            </p>

            <div class="pt-2 border-t border-stone-100 flex items-center justify-between text-[10.5px] text-stone-500">
              <span class="font-semibold truncate max-w-[150px]">{{ thread.author || 'Docente' }}</span>
              <span class="flex items-center gap-1 font-bold text-brand-700 bg-brand-50 px-1.5 py-0.2 rounded border border-brand-200/80">
                <MessageCircle class="w-3 h-3" />
                <span>{{ thread.messages?.length || 1 }}</span>
              </span>
            </div>
          </div>
        </div>

        <div v-else class="text-center py-12 bg-pastel-surface/30 rounded-xl border border-dashed border-pastel-border space-y-2">
          <MessageSquare class="w-8 h-8 text-stone-300 mx-auto" />
          <p class="text-xs font-bold text-stone-600">Nenhum comentário encontrado.</p>
          <p class="text-[11px] text-pastel-muted px-4">
            Utilize o botão "Novo Comentário" para compartilhar uma ideia ou dúvida no fórum.
          </p>
        </div>
      </div>

      <!-- Coluna da Direita: Discussão Selecionada & Respostas Abertas -->
      <div class="lg:col-span-2 bg-white rounded-2xl border border-pastel-border shadow-soft flex flex-col justify-between overflow-hidden min-h-[550px]">
        <template v-if="selectedThread">
          <!-- Cabeçalho do Comentário Selecionado -->
          <div class="p-5 border-b border-pastel-border bg-pastel-sand/40 space-y-2">
            <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
              <span
                v-if="hasStudentMention(selectedThread)"
                class="text-xs font-extrabold text-amber-900 bg-amber-100/90 border border-amber-300 px-3 py-1 rounded-full flex items-center gap-1.5 w-fit"
              >
                <UserCheck class="w-3.5 h-3.5 text-amber-700" />
                <span>Estudante Mencionado: {{ selectedThread.studentName || selectedThread.studentContext }}</span>
              </span>
              <span
                v-else
                class="text-xs font-bold text-stone-700 bg-stone-100 border border-stone-200 px-3 py-1 rounded-full flex items-center gap-1.5 w-fit"
              >
                <Users class="w-3.5 h-3.5 text-stone-500" />
                <span>Discussão Aberta da Turma / Equipe</span>
              </span>

              <span class="text-xs text-stone-500 font-medium">Publicado em {{ selectedThread.date }}</span>
            </div>

            <h3 class="text-base font-black text-stone-900 tracking-tight">
              {{ selectedThread.title }}
            </h3>
            <p class="text-xs text-stone-500">
              Iniciado por <strong class="text-stone-800">{{ selectedThread.author }}</strong>
            </p>
          </div>

          <!-- Mensagens / Respostas da Discussão -->
          <div class="p-5 overflow-y-auto space-y-4 flex-1 max-h-[460px]">
            <div
              v-for="(msg, idx) in (selectedThread.messages || [])"
              :key="msg.id || idx"
              class="flex items-start gap-3"
            >
              <div class="w-9 h-9 rounded-xl bg-gradient-to-br from-brand-500 to-amber-500 text-white flex items-center justify-center font-black text-xs flex-shrink-0 shadow-xs">
                {{ msg.initials || 'PR' }}
              </div>

              <div class="flex-1 bg-pastel-surface/80 p-4 rounded-2xl border border-pastel-border/80 space-y-1.5">
                <div class="flex items-center justify-between">
                  <div class="flex items-center gap-2">
                    <span class="text-xs font-bold text-stone-900">{{ msg.sender }}</span>
                    <span class="text-[10px] font-semibold text-brand-800 bg-brand-50 px-2 py-0.5 rounded-full border border-brand-200">
                      {{ msg.role || 'Professora Regente' }}
                    </span>
                  </div>
                  <span class="text-[10.5px] text-stone-400">{{ msg.time }}</span>
                </div>

                <p class="text-xs text-stone-800 leading-relaxed whitespace-pre-line">
                  {{ msg.text }}
                </p>
              </div>
            </div>
          </div>

          <!-- Caixa de Resposta Rápida do Fórum -->
          <div class="p-4 border-t border-pastel-border bg-pastel-sand/30 flex items-center gap-2">
            <input
              v-model="replyText"
              @keyup.enter="sendReply"
              type="text"
              placeholder="Escreva uma resposta, orientação ou contribuição pedagógica..."
              class="flex-1 bg-white border border-pastel-border rounded-xl px-4 py-2.5 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
            />
            <button
              @click="sendReply"
              :disabled="!replyText.trim()"
              class="px-4 py-2.5 bg-brand-600 hover:bg-brand-700 disabled:opacity-50 active:scale-95 text-white font-bold text-xs rounded-xl shadow-xs transition-all flex items-center gap-1.5 cursor-pointer flex-shrink-0"
            >
              <span>Responder</span>
              <Send class="w-3.5 h-3.5" />
            </button>
          </div>
        </template>

        <!-- Estado Vazio: Nenhum Tópico Selecionado -->
        <div v-else class="flex-1 flex flex-col items-center justify-center p-8 text-center text-xs text-stone-400 space-y-2">
          <MessageSquare class="w-10 h-10 text-stone-300" />
          <p class="font-bold text-stone-600">Nenhum comentário selecionado</p>
          <p class="max-w-xs text-pastel-muted">
            Selecione uma discussão na lista ao lado ou clique em "+ Novo Comentário" para iniciar uma nova conversa.
          </p>
        </div>
      </div>
    </div>

    <!-- Modal Leve: Publicar Novo Comentário no Fórum -->
    <div
      v-if="isCommentModalOpen"
      class="fixed inset-0 bg-stone-900/50 backdrop-blur-xs z-50 flex items-center justify-center p-4 overflow-y-auto"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-lg w-full p-6 space-y-4 animate-in fade-in zoom-in-95 duration-200">
        <div class="flex items-center justify-between border-b border-pastel-border pb-3">
          <div class="flex items-center gap-2">
            <div class="w-7 h-7 rounded-lg bg-brand-100 text-brand-700 flex items-center justify-center">
              <MessageSquare class="w-4 h-4" />
            </div>
            <h3 class="text-sm font-black text-stone-900">Novo Comentário no Fórum</h3>
          </div>
          <button @click="isCommentModalOpen = false" class="p-1.5 rounded-xl text-stone-400 hover:text-stone-700 cursor-pointer">
            <X class="w-4 h-4" />
          </button>
        </div>

        <form @submit.prevent="submitComment" class="space-y-4">
          <!-- Campo 1: Título do Comentário -->
          <div>
            <label class="block text-xs font-bold text-stone-700 mb-1">
              Título do Comentário *
              <span class="block text-[11px] font-normal text-stone-500 mt-0.5">
                Defina de forma direta o assunto ou tema principal da postagem.
              </span>
            </label>
            <input
              v-model="newCommentForm.title"
              required
              type="text"
              placeholder="Ex: Adaptação de dinâmica de grupo em Ciências"
              class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500"
            />
          </div>

          <!-- Campo 2: Estudante mencionado? -->
          <div class="p-3.5 rounded-2xl bg-pastel-surface/60 border border-pastel-border space-y-2.5">
            <label class="block text-xs font-bold text-stone-800">
              Estudante mencionado?
              <span class="block text-[11px] font-normal text-stone-500 mt-0.5">
                Indique se esta postagem envolve um aluno específico da plataforma.
              </span>
            </label>

            <!-- Seletor Sim / Não -->
            <div class="grid grid-cols-2 gap-2">
              <button
                type="button"
                @click="newCommentForm.hasStudent = false; newCommentForm.studentId = ''"
                :class="[
                  'py-2 px-3 rounded-xl text-xs font-bold border transition-all text-center cursor-pointer',
                  !newCommentForm.hasStudent
                    ? 'bg-white border-brand-500 text-brand-700 shadow-xs'
                    : 'bg-pastel-surface border-stone-200 text-stone-600 hover:bg-stone-100'
                ]"
              >
                Não (Discussão Geral)
              </button>

              <button
                type="button"
                @click="newCommentForm.hasStudent = true"
                :class="[
                  'py-2 px-3 rounded-xl text-xs font-bold border transition-all text-center cursor-pointer',
                  newCommentForm.hasStudent
                    ? 'bg-brand-50 border-brand-500 text-brand-800 shadow-xs font-extrabold'
                    : 'bg-pastel-surface border-stone-200 text-stone-600 hover:bg-stone-100'
                ]"
              >
                Sim (Mencionar Estudante)
              </button>
            </div>

            <!-- Se SIM: Puxar a lista de estudantes cadastrados -->
            <div v-if="newCommentForm.hasStudent" class="pt-2 border-t border-pastel-border/60 space-y-1 animate-in fade-in duration-150">
              <label class="block text-[11px] font-bold text-brand-900">
                Selecione o Estudante Cadastrado *
              </label>
              <select
                v-model="newCommentForm.studentId"
                required
                class="w-full bg-white border border-brand-300 rounded-xl px-3 py-2 text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-600"
              >
                <option value="" disabled>Escolha um estudante da lista...</option>
                <option
                  v-for="s in students"
                  :key="s.id"
                  :value="s.id"
                >
                  {{ s.name }} — {{ s.className || 'Turma Cadastrada' }} ({{ s.inclusiveProfile || (s.hasSpecialNeeds ? 'PEI' : 'Desenvolvimento Regular') }})
                </option>
              </select>
              <p v-if="students.length === 0" class="text-[10.5px] text-amber-600">
                Nenhum estudante encontrado no banco de dados. Cadastre um aluno no menu Gestão de Alunos.
              </p>
            </div>
          </div>

          <!-- Campo 3: Comentário -->
          <div>
            <label class="block text-xs font-bold text-stone-700 mb-1">
              Comentário *
              <span class="block text-[11px] font-normal text-stone-500 mt-0.5">
                Compartilhe o relato, reflexão, orientação ou dúvida com a equipe.
              </span>
            </label>
            <textarea
              v-model="newCommentForm.content"
              required
              rows="4"
              placeholder="Escreva aqui seu comentário, observação de sala de aula ou dúvida pedagógica..."
              class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500 leading-relaxed"
            ></textarea>
          </div>

          <div class="pt-3 border-t border-pastel-border flex items-center justify-end gap-2">
            <button
              type="button"
              @click="isCommentModalOpen = false"
              class="px-4 py-2 text-xs font-bold text-stone-600 rounded-xl hover:bg-stone-50 cursor-pointer"
            >
              Cancelar
            </button>
            <button
              type="submit"
              class="px-5 py-2 bg-brand-600 hover:bg-brand-700 active:scale-95 text-white font-bold text-xs rounded-xl shadow-md shadow-brand-600/20 cursor-pointer transition-all"
            >
              Publicar no Fórum
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import {
  MessageSquare,
  Plus,
  Search,
  UserCheck,
  Users,
  Send,
  X,
  MessageCircle
} from 'lucide-vue-next'
import { forumApi } from '../services/api'
import { useStudents } from '../composables/useStudents'
import { useModalDialog } from '../composables/useModalDialog'
import { useAuth } from '../composables/useAuth'

const { alertSuccess, alertDanger, alertWarning } = useModalDialog()
const { students, fetchStudents } = useStudents()
const { currentUser } = useAuth()

const threads = ref([])
const selectedThread = ref(null)
const replyText = ref('')
const isLoadingThreads = ref(false)
const searchQuery = ref('')
const activeFilter = ref('todos') // 'todos' | 'com-aluno' | 'gerais'

const isCommentModalOpen = ref(false)
const newCommentForm = ref({
  title: '',
  hasStudent: false,
  studentId: '',
  content: ''
})

function hasStudentMention(t) {
  if (!t) return false
  if (t.studentId) return true
  const ctx = String(t.studentContext || '').toLowerCase()
  return (
    Boolean(t.studentName) ||
    (ctx && !ctx.includes('geral') && !ctx.includes('coletivo') && ctx !== 'discussão geral')
  )
}

function getFirstMessage(t) {
  if (t?.messages && t.messages.length > 0) {
    return t.messages[0].text
  }
  return 'Comentário inicial no fórum.'
}

const threadsWithStudentCount = computed(() => {
  return threads.value.filter(t => hasStudentMention(t)).length
})

const threadsGeneralCount = computed(() => {
  return threads.value.filter(t => !hasStudentMention(t)).length
})

const filteredThreads = computed(() => {
  let list = threads.value

  if (activeFilter.value === 'com-aluno') {
    list = list.filter(t => hasStudentMention(t))
  } else if (activeFilter.value === 'gerais') {
    list = list.filter(t => !hasStudentMention(t))
  }

  const q = searchQuery.value.trim().toLowerCase()
  if (!q) return list

  return list.filter(t => {
    const title = (t.title || '').toLowerCase()
    const ctx = (t.studentContext || '').toLowerCase()
    const stName = (t.studentName || '').toLowerCase()
    const author = (t.author || '').toLowerCase()
    const firstMsg = getFirstMessage(t).toLowerCase()
    return (
      title.includes(q) ||
      ctx.includes(q) ||
      stName.includes(q) ||
      author.includes(q) ||
      firstMsg.includes(q)
    )
  })
})

async function fetchThreads() {
  isLoadingThreads.value = true
  try {
    const data = await forumApi.list()
    threads.value = Array.isArray(data) ? data : []
    if (threads.value.length > 0) {
      if (!selectedThread.value) {
        selectedThread.value = threads.value[0]
      } else {
        const stillExists = threads.value.find(t => t.id === selectedThread.value.id)
        selectedThread.value = stillExists || threads.value[0]
      }
    }
  } catch (err) {
    console.error('Erro ao carregar comentários do fórum:', err)
  } finally {
    isLoadingThreads.value = false
  }
}

onMounted(async () => {
  await Promise.all([fetchStudents(), fetchThreads()])
})

function openNewCommentModal() {
  newCommentForm.value = {
    title: '',
    hasStudent: false,
    studentId: '',
    content: ''
  }
  isCommentModalOpen.value = true
}

async function submitComment() {
  if (!newCommentForm.value.title.trim()) {
    await alertWarning({
      title: 'Título Obrigatório',
      message: 'Por favor, informe o Título do Comentário.'
    })
    return
  }

  if (newCommentForm.value.hasStudent && !newCommentForm.value.studentId) {
    await alertWarning({
      title: 'Estudante Não Selecionado',
      message: 'Você indicou que há um estudante mencionado. Por favor, selecione o aluno na lista.'
    })
    return
  }

  if (!newCommentForm.value.content.trim()) {
    await alertWarning({
      title: 'Comentário Obrigatório',
      message: 'Por favor, escreva o seu Comentário.'
    })
    return
  }

  try {
    let studentContext = 'Discussão Geral'
    let studentDbId = null

    if (newCommentForm.value.hasStudent && newCommentForm.value.studentId) {
      studentDbId = newCommentForm.value.studentId
      const found = students.value.find(s => s.id === studentDbId || String(s.numericId) === String(studentDbId))
      if (found) {
        studentContext = `${found.name} (${found.className || 'Turma Cadastrada'})`
      }
    }

    const payload = {
      title: newCommentForm.value.title.trim(),
      studentContext,
      studentId: studentDbId,
      initialMessage: newCommentForm.value.content.trim(),
      tags: newCommentForm.value.hasStudent ? ['Estudante', 'PEI'] : ['Geral', 'Comunidade']
    }

    const created = await forumApi.create(payload)

    isCommentModalOpen.value = false
    await fetchThreads()
    if (created) {
      selectedThread.value = created
    }
    await alertSuccess({
      title: 'Comentário Publicado!',
      message: 'Seu comentário foi registrado com sucesso no fórum da comunidade.'
    })
  } catch (err) {
    console.error('Erro ao publicar comentário no fórum:', err)
    await alertDanger({
      title: 'Erro ao Publicar',
      message: 'Erro ao publicar comentário: ' + (err.message || 'Tente novamente.')
    })
  }
}

async function sendReply() {
  if (!replyText.value.trim() || !selectedThread.value) return
  const text = replyText.value.trim()
  replyText.value = ''

  const authorName = currentUser.value?.name || 'Professora Regente'
  const authorRole = currentUser.value?.role || 'Professora Regente'

  try {
    await forumApi.reply(selectedThread.value.id, text, authorRole)
    if (selectedThread.value.messages) {
      selectedThread.value.messages.push({
        id: 'msg-' + Date.now(),
        sender: authorName,
        role: authorRole,
        initials: authorName.substring(0, 2).toUpperCase(),
        time: 'Agora',
        text
      })
    }
  } catch (err) {
    console.error('Erro ao responder no fórum:', err)
    await alertDanger({
      title: 'Erro no Envio',
      message: 'Erro ao enviar resposta: ' + (err.message || 'Tente novamente.')
    })
  }
}
</script>
