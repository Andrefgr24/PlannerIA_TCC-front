<template>
  <div class="space-y-6">
    <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft">
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Portais, Acompanhamento & Fórum PEI</h2>
          <p class="text-xs text-pastel-muted mt-0.5">
            Canal integrado de mediação entre docentes, especialistas em AEE, coordenação pedagógica e famílias.
          </p>
        </div>

        <div class="flex p-1 bg-pastel-surface rounded-xl border border-pastel-border text-xs font-semibold text-stone-600">
          <button
            @click="activeSubTab = 'tracking'"
            :class="['px-4 py-2 rounded-lg transition-all flex items-center gap-2', activeSubTab === 'tracking' ? 'bg-white text-brand-700 shadow-sm font-bold' : '']"
          >
            <Activity class="w-4 h-4" />
            <span>Acompanhamento Pedagógico</span>
          </button>

          <button
            @click="activeSubTab = 'doubts'"
            :class="['px-4 py-2 rounded-lg transition-all flex items-center gap-2', activeSubTab === 'doubts' ? 'bg-white text-brand-700 shadow-sm font-bold' : '']"
          >
            <MessageSquare class="w-4 h-4" />
            <span>Tirar Dúvidas & Fórum</span>
            <span class="w-2 h-2 rounded-full bg-brand-500"></span>
          </button>
        </div>
      </div>
    </div>

    <div v-if="activeSubTab === 'tracking'" class="space-y-4">
      <div class="flex items-center justify-between">
        <span class="text-xs font-bold uppercase tracking-wider text-stone-600">Linha de Evolução e Intervenções</span>
        <button
          @click="openNewLogModal"
          class="flex items-center gap-1.5 px-3 py-1.5 bg-brand-500 hover:bg-brand-600 text-white font-bold text-xs rounded-xl shadow-sm transition-all"
        >
          <Plus class="w-3.5 h-3.5" />
          <span>Novo Registro Descritivo</span>
        </button>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div
          v-for="log in logs"
          :key="log.id"
          class="bg-white rounded-2xl border border-pastel-border p-5 shadow-soft hover:shadow-soft-hover transition-all flex flex-col justify-between"
        >
          <div>
            <div class="flex items-center justify-between mb-3">
              <span class="text-[10px] font-extrabold uppercase tracking-wider px-2 py-0.5 rounded bg-brand-50 text-brand-800 border border-brand-200">
                {{ log.type }}
              </span>
              <span class="text-[11px] font-semibold text-pastel-muted">{{ log.date }}</span>
            </div>

            <h3 class="font-bold text-sm text-stone-900 mb-1">{{ log.title }}</h3>
            <p class="text-xs text-brand-700 font-medium mb-3 flex items-center gap-1">
              <UserCheck class="w-3.5 h-3.5" />
              <span>Estudante: {{ log.studentName }}</span>
            </p>

            <p class="text-xs text-stone-600 leading-relaxed bg-pastel-surface/60 p-3 rounded-xl border border-pastel-border/60">
              {{ log.content }}
            </p>
          </div>

          <div class="mt-4 pt-3 border-t border-stone-100 flex items-center justify-between">
            <span class="text-[11px] text-stone-500 font-medium truncate max-w-[170px]">{{ log.author }}</span>
            <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-emerald-50 text-emerald-700 border border-emerald-200">
              {{ log.status }}
            </span>
          </div>
        </div>
      </div>
    </div>

    <div v-else-if="activeSubTab === 'doubts'" class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
        <div class="flex items-center justify-between">
          <h3 class="text-xs font-bold uppercase tracking-wider text-stone-700">Tópicos de Discussão</h3>
          <span class="text-xs font-bold text-brand-700 bg-brand-50 px-2 py-0.5 rounded-full border border-brand-100">
            {{ threads.length }} Abertos
          </span>
        </div>

        <div class="space-y-2">
          <div
            v-for="thread in threads"
            :key="thread.id"
            @click="selectedThread = thread"
            :class="[
              'p-3.5 rounded-xl border transition-all cursor-pointer space-y-1.5',
              selectedThread?.id === thread.id
                ? 'bg-pastel-peach/40 border-brand-400 shadow-sm'
                : 'border-pastel-border hover:bg-stone-50'
            ]"
          >
            <div class="flex items-center justify-between">
              <span class="text-[10px] font-bold text-brand-800 bg-brand-100 px-1.5 py-0.2 rounded truncate max-w-[150px]">
                {{ thread.studentContext }}
              </span>
              <span class="text-[10px] text-stone-400">{{ thread.date }}</span>
            </div>

            <h4 class="text-xs font-bold text-stone-900 leading-snug">{{ thread.title }}</h4>

            <div class="flex flex-wrap gap-1 pt-1">
              <span
                v-for="t in thread.tags"
                :key="t"
                class="text-[9px] font-semibold px-1.5 py-0.5 rounded bg-stone-100 text-stone-600"
              >
                {{ t }}
              </span>
            </div>
          </div>
        </div>
      </div>

      <div class="lg:col-span-2 bg-white rounded-2xl border border-pastel-border shadow-soft flex flex-col justify-between overflow-hidden min-h-[500px]">
        <div v-if="selectedThread" class="p-5 border-b border-pastel-border bg-pastel-sand/50">
          <div class="flex items-start justify-between gap-4">
            <div>
              <span class="text-[11px] font-bold text-brand-700 bg-brand-100 px-2 py-0.5 rounded-full">
                Contexto: {{ selectedThread.studentContext }}
              </span>
              <h3 class="text-base font-bold text-stone-900 mt-2">{{ selectedThread.title }}</h3>
            </div>
          </div>
        </div>

        <div v-if="selectedThread" class="p-5 overflow-y-auto space-y-4 flex-1">
          <div
            v-for="msg in selectedThread.messages"
            :key="msg.id"
            class="flex items-start gap-3"
          >
            <div class="w-9 h-9 rounded-xl bg-brand-100 border border-brand-200 flex items-center justify-center font-bold text-xs text-brand-900 flex-shrink-0">
              {{ msg.initials }}
            </div>
            <div class="flex-1 bg-pastel-surface/80 p-3.5 rounded-2xl border border-pastel-border/80 space-y-1">
              <div class="flex items-center justify-between">
                <div class="flex items-center gap-2">
                  <span class="text-xs font-bold text-stone-900">{{ msg.sender }}</span>
                  <span class="text-[10px] font-semibold text-brand-800 bg-brand-50 px-1.5 py-0.2 rounded border border-brand-200">
                    {{ msg.role }}
                  </span>
                </div>
                <span class="text-[10px] text-stone-400">{{ msg.time }}</span>
              </div>
              <p class="text-xs text-stone-700 leading-relaxed">{{ msg.text }}</p>
            </div>
          </div>
        </div>

        <div v-if="selectedThread" class="p-4 border-t border-pastel-border bg-pastel-sand/40 flex items-center gap-2">
          <input
            v-model="replyText"
            @keyup.enter="sendReply"
            type="text"
            placeholder="Escreva uma orientação, sugestão ou resposta pedagógica..."
            class="flex-1 bg-white border border-pastel-border rounded-xl px-4 py-2.5 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
          />
          <button
            @click="sendReply"
            class="px-4 py-2.5 bg-brand-500 hover:bg-brand-600 active:scale-95 text-white font-bold text-xs rounded-xl shadow-sm transition-all flex items-center gap-1.5"
          >
            <span>Responder</span>
            <Send class="w-3.5 h-3.5" />
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import {
  Activity,
  MessageSquare,
  Plus,
  UserCheck,
  Send
} from 'lucide-vue-next'
import { monitoringLogs, doubtThreads } from '../data/mockData'

const activeSubTab = ref('tracking')
const logs = ref([...monitoringLogs])
const threads = ref([...doubtThreads])
const selectedThread = ref(threads.value[0])
const replyText = ref('')

function sendReply() {
  if (!replyText.value.trim() || !selectedThread.value) return
  selectedThread.value.messages.push({
    id: 'msg-' + Date.now(),
    sender: 'Profa. Kero Albuquerque',
    role: 'Professora Regente',
    initials: 'CA',
    time: 'Agora',
    text: replyText.value
  })
  replyText.value = ''
}

function openNewLogModal() {
  logs.value.unshift({
    id: 'mon-' + Date.now(),
    studentId: 'alu-01',
    studentName: 'Lucas Gabriel Oliveira',
    date: '2026-03-01',
    author: 'Profa. Kero Albuquerque',
    type: 'Intervenção em Sala',
    title: 'Registro de Adaptação Concluída',
    content: 'Nova estratégia de organização com apoio visual concluída com sucesso durante a dinâmica em grupo.',
    status: 'Meta Atingida'
  })
}
</script>
