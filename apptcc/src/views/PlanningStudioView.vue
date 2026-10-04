<template>
  <div class="space-y-6">
    <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
      <div class="flex flex-col lg:flex-row lg:items-center justify-between gap-4">
        <div>
          <div class="flex items-center gap-2">
            <h2 class="text-xl font-black text-stone-900 tracking-tight">Estúdio de Planejamento Adaptativo</h2>
            <span class="text-xs font-bold px-2.5 py-0.5 rounded-full bg-emerald-50 text-emerald-800 border border-emerald-200 flex items-center gap-1">
              <Sparkles class="w-3 h-3 text-emerald-600" />
              <span>DUA Conectado</span>
            </span>
          </div>
          <p class="text-xs text-pastel-muted mt-0.5">
            Construção modular de sequências didáticas por momentos de aprendizagem e diferenciação pedagógica.
          </p>
        </div>

        <div class="flex items-center gap-2.5 flex-wrap">
          <button
            @click="$emit('toggle-context-panel')"
            class="flex items-center gap-2 px-3.5 py-2 bg-pastel-peach/60 hover:bg-pastel-peach border border-brand-200 text-brand-900 font-bold text-xs rounded-xl transition-all shadow-sm"
          >
            <Sidebar class="w-4 h-4 text-brand-600" />
            <span>Biblioteca & Diretrizes PEI</span>
          </button>

          <button
            @click="addMoment"
            class="flex items-center gap-2 px-4 py-2 bg-brand-500 hover:bg-brand-600 active:scale-95 text-white font-bold text-xs rounded-xl transition-all shadow-md shadow-brand-500/20"
          >
            <Plus class="w-4 h-4" />
            <span>Adicionar Momento</span>
          </button>
        </div>
      </div>

      <div class="grid grid-cols-1 sm:grid-cols-3 gap-3 pt-3 border-t border-pastel-border/70">
        <div>
          <label class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider mb-1">Período Letivo</label>
          <div class="relative">
            <Calendar class="w-4 h-4 text-stone-400 absolute left-3 top-1/2 -translate-y-1/2" />
            <select
              v-model="selectedPeriod"
              class="w-full bg-pastel-surface border border-pastel-border pl-9 pr-3 py-1.5 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option value="1º Bimestre - Semana 4">1º Bimestre - Semana 4</option>
              <option value="1º Bimestre - Semana 5">1º Bimestre - Semana 5</option>
              <option value="2º Bimestre - Semana 1">2º Bimestre - Semana 1</option>
            </select>
          </div>
        </div>

        <div>
          <label class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider mb-1">Componente Curricular</label>
          <div class="relative">
            <BookOpen class="w-4 h-4 text-stone-400 absolute left-3 top-1/2 -translate-y-1/2" />
            <select
              v-model="selectedSubject"
              class="w-full bg-pastel-surface border border-pastel-border pl-9 pr-3 py-1.5 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option value="Ciências da Natureza">Ciências da Natureza</option>
              <option value="Língua Portuguesa">Língua Portuguesa</option>
              <option value="Matemática">Matemática</option>
              <option value="História & Geografia">História & Geografia</option>
            </select>
          </div>
        </div>

        <div>
          <label class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider mb-1">Eixo / Código BNCC</label>
          <div class="relative">
            <Target class="w-4 h-4 text-stone-400 absolute left-3 top-1/2 -translate-y-1/2" />
            <select
              v-model="selectedAxis"
              class="w-full bg-pastel-surface border border-pastel-border pl-9 pr-3 py-1.5 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option value="EF05CI02 - Cadeias Alimentares">EF05CI02 - Cadeias Alimentares & Ecologia</option>
              <option value="EF05CI03 - Transformações Físicas">EF05CI03 - Transformações Físicas</option>
              <option value="EF05LP01 - Grafia e Coesão">EF05LP01 - Grafia e Coesão</option>
            </select>
          </div>
        </div>
      </div>
    </div>

    <div class="bg-gradient-to-r from-brand-500/10 via-amber-50 to-brand-50/50 p-4 rounded-2xl border border-brand-200/80 flex flex-col md:flex-row md:items-center justify-between gap-3">
      <div class="flex items-center gap-3">
        <div class="w-9 h-9 rounded-xl bg-brand-500 text-white flex items-center justify-center font-black">
          5A
        </div>
        <div>
          <h3 class="text-sm font-bold text-stone-900">{{ currentPlan.title }}</h3>
          <p class="text-xs text-stone-600">Turma: 5º Ano A &bull; Duração Total: {{ currentPlan.totalDuration }} &bull; 3 Alunos com PEI vinculados</p>
        </div>
      </div>

      <div class="flex items-center gap-2">
        <span class="text-xs font-bold text-emerald-800 bg-emerald-100/90 px-3 py-1 rounded-full border border-emerald-300">
          {{ currentPlan.inclusionRating }}
        </span>
      </div>
    </div>

    <div class="space-y-4">
      <div
        v-for="(moment, index) in currentPlan.moments"
        :key="moment.id"
        class="bg-white rounded-2xl border border-pastel-border shadow-soft hover:shadow-soft-hover transition-all overflow-hidden"
      >
        <div class="p-4 bg-pastel-sand/50 border-b border-pastel-border flex flex-col sm:flex-row sm:items-center justify-between gap-2">
          <div class="flex items-center gap-3">
            <span class="w-6 h-6 rounded-full bg-stone-800 text-white text-xs font-black flex items-center justify-center">
              {{ index + 1 }}
            </span>
            <h4 class="font-extrabold text-sm text-stone-900">{{ moment.title }}</h4>
            <span :class="['text-[10px] font-bold px-2.5 py-0.5 rounded-full border', moment.badgeColor]">
              {{ moment.type }}
            </span>
          </div>

          <div class="flex items-center gap-3">
            <div class="flex items-center gap-1 text-xs font-semibold text-stone-500 bg-white px-2.5 py-1 rounded-lg border border-pastel-border">
              <Clock class="w-3.5 h-3.5 text-brand-600" />
              <span>{{ moment.duration }}</span>
            </div>

            <button
              @click="removeMoment(index)"
              class="p-1 rounded-lg text-stone-400 hover:text-rose-600 hover:bg-rose-50 transition-colors"
              title="Remover momento"
            >
              <Trash2 class="w-4 h-4" />
            </button>
          </div>
        </div>

        <div class="p-5 space-y-4">
          <p class="text-xs text-stone-700 leading-relaxed bg-pastel-surface/60 p-3 rounded-xl border border-pastel-border/60">
            {{ moment.description }}
          </p>

          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div class="bg-amber-50/40 rounded-xl p-3.5 border border-amber-200/60 space-y-2.5">
              <div class="flex items-center justify-between">
                <span class="text-xs font-bold text-amber-900 flex items-center gap-1.5">
                  <CheckSquare class="w-3.5 h-3.5 text-amber-600" />
                  <span>Atividades ({{ moment.activities?.length || 0 }})</span>
                </span>
                <button
                  @click="openAddActivity(moment)"
                  class="text-[11px] font-bold text-amber-800 hover:text-amber-950 flex items-center gap-0.5"
                >
                  <Plus class="w-3 h-3" />
                  <span>Add</span>
                </button>
              </div>

              <div class="space-y-1.5">
                <div
                  v-for="(act, aIdx) in moment.activities"
                  :key="aIdx"
                  class="flex items-start gap-2 text-xs bg-white p-2 rounded-lg border border-amber-100"
                >
                  <input
                    type="checkbox"
                    v-model="act.completed"
                    class="mt-0.5 rounded text-brand-500 focus:ring-brand-400"
                  />
                  <span :class="['flex-1', act.completed ? 'line-through text-stone-400' : 'text-stone-700']">
                    {{ act.name }}
                  </span>
                </div>
                <p v-if="!moment.activities?.length" class="text-[11px] text-stone-400 italic">
                  Nenhuma atividade cadastrada.
                </p>
              </div>
            </div>

            <div class="bg-blue-50/40 rounded-xl p-3.5 border border-blue-200/60 space-y-2.5">
              <div class="flex items-center justify-between">
                <span class="text-xs font-bold text-blue-900 flex items-center gap-1.5">
                  <FileQuestion class="w-3.5 h-3.5 text-blue-600" />
                  <span>Exercícios ({{ moment.exercises?.length || 0 }})</span>
                </span>
                <button
                  @click="openAddExercise(moment)"
                  class="text-[11px] font-bold text-blue-800 hover:text-blue-950 flex items-center gap-0.5"
                >
                  <Plus class="w-3 h-3" />
                  <span>Add</span>
                </button>
              </div>

              <div class="space-y-1.5">
                <div
                  v-for="(ex, eIdx) in moment.exercises"
                  :key="eIdx"
                  class="text-xs bg-white p-2 rounded-lg border border-blue-100 text-stone-700 flex items-start gap-2"
                >
                  <span class="w-1.5 h-1.5 rounded-full bg-blue-500 mt-1.5 flex-shrink-0"></span>
                  <span class="flex-1">{{ ex.name }}</span>
                </div>
                <p v-if="!moment.exercises?.length" class="text-[11px] text-stone-400 italic">
                  Nenhum exercício neste momento.
                </p>
              </div>
            </div>

            <div class="bg-purple-50/40 rounded-xl p-3.5 border border-purple-200/60 space-y-2.5">
              <div class="flex items-center justify-between">
                <span class="text-xs font-bold text-purple-900 flex items-center gap-1.5">
                  <BookmarkPlus class="w-3.5 h-3.5 text-purple-600" />
                  <span>Pedidos de Agenda & AEE</span>
                </span>
                <button
                  @click="openAddAgenda(moment)"
                  class="text-[11px] font-bold text-purple-800 hover:text-purple-950 flex items-center gap-0.5"
                >
                  <Plus class="w-3 h-3" />
                  <span>Add</span>
                </button>
              </div>

              <div class="space-y-1.5">
                <div
                  v-for="(ag, agIdx) in moment.agendaRequests"
                  :key="agIdx"
                  class="text-xs bg-white p-2 rounded-lg border border-purple-100 text-stone-700 space-y-0.5"
                >
                  <span class="text-[10px] font-bold px-1.5 py-0.2 bg-purple-100 text-purple-800 rounded">
                    {{ ag.type }}
                  </span>
                  <p class="text-[11px] text-stone-700 mt-1">{{ ag.title }}</p>
                </div>
                <p v-if="!moment.agendaRequests?.length" class="text-[11px] text-stone-400 italic">
                  Nenhum pedido de agenda.
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div
      v-if="modalItem.show"
      class="fixed inset-0 bg-stone-900/40 backdrop-blur-sm z-50 flex items-center justify-center p-4"
    >
      <div class="bg-white rounded-2xl border border-pastel-border shadow-2xl max-w-md w-full p-5 space-y-4">
        <h3 class="text-sm font-bold text-stone-900">
          Adicionar {{ modalItem.type }} ao momento
        </h3>

        <div>
          <label class="block text-xs font-bold text-stone-700 mb-1">Descrição do Item</label>
          <input
            v-model="modalItem.text"
            type="text"
            placeholder="Digite o conteúdo ou diretriz adaptada..."
            class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500"
          />
        </div>

        <div class="flex items-center justify-end gap-2 pt-2">
          <button
            @click="modalItem.show = false"
            class="px-3 py-1.5 text-xs font-bold text-stone-600 hover:text-stone-900"
          >
            Cancelar
          </button>
          <button
            @click="confirmAddItem"
            class="px-4 py-1.5 bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold rounded-xl shadow-sm"
          >
            Salvar
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import {
  Sparkles,
  Sidebar,
  Plus,
  Calendar,
  BookOpen,
  Target,
  Clock,
  Trash2,
  CheckSquare,
  FileQuestion,
  BookmarkPlus
} from 'lucide-vue-next'
import { initialPlans } from '../data/mockData'

defineEmits(['toggle-context-panel'])

const selectedPeriod = ref('1º Bimestre - Semana 4')
const selectedSubject = ref('Ciências da Natureza')
const selectedAxis = ref('EF05CI02 - Cadeias Alimentares')

const currentPlan = ref(initialPlans[0])

const modalItem = ref({
  show: false,
  targetMoment: null,
  type: '',
  text: ''
})

function addMoment() {
  const newId = 'mom-' + (currentPlan.value.moments.length + 1)
  currentPlan.value.moments.push({
    id: newId,
    title: 'Novo Momento Didático',
    duration: '20 min',
    type: 'Atividade Prática',
    badgeColor: 'bg-emerald-100 text-emerald-800 border-emerald-200',
    description: 'Descreva a mediação e estratégias com base no DUA para este bloco.',
    activities: [],
    exercises: [],
    agendaRequests: []
  })
}

function removeMoment(index) {
  currentPlan.value.moments.splice(index, 1)
}

function openAddActivity(moment) {
  modalItem.value = {
    show: true,
    targetMoment: moment,
    type: 'Atividade',
    text: ''
  }
}

function openAddExercise(moment) {
  modalItem.value = {
    show: true,
    targetMoment: moment,
    type: 'Exercício',
    text: ''
  }
}

function openAddAgenda(moment) {
  modalItem.value = {
    show: true,
    targetMoment: moment,
    type: 'Pedido de Agenda / AEE',
    text: ''
  }
}

function confirmAddItem() {
  if (!modalItem.value.text.trim()) return
  const moment = modalItem.value.targetMoment

  if (modalItem.value.type === 'Atividade') {
    if (!moment.activities) moment.activities = []
    moment.activities.push({ name: modalItem.value.text, completed: false })
  } else if (modalItem.value.type === 'Exercício') {
    if (!moment.exercises) moment.exercises = []
    moment.exercises.push({ name: modalItem.value.text })
  } else {
    if (!moment.agendaRequests) moment.agendaRequests = []
    moment.agendaRequests.push({ type: 'AEE/Apoio', title: modalItem.value.text })
  }

  modalItem.value.show = false
}

defineExpose({
  addMoment
})
</script>
