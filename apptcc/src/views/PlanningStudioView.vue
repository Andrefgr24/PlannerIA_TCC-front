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
            class="flex items-center gap-2 px-4 py-2 bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white font-bold text-xs rounded-xl transition-all shadow-md shadow-emerald-600/20 cursor-pointer"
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
          <div class="flex items-center gap-2 flex-wrap">
            <h3 class="text-sm font-bold text-stone-900">{{ currentPlan.title }}</h3>
            <span v-if="currentPlan.type" class="text-[10.5px] font-extrabold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-800 border border-brand-200">
              Tipo: {{ currentPlan.type }}
            </span>
          </div>
          <p class="text-xs text-stone-600 flex items-center gap-1.5 flex-wrap">
            <span>Turma: <strong>{{ currentPlan.className || 'Vincular turma posteriormente no estúdio' }}</strong></span>
            &bull;
            <span>Duração Total: {{ currentPlan.totalDuration }}</span>
            &bull;
            <span>Alunos com PEI vinculados</span>
          </p>
        </div>
      </div>

      <div class="flex items-center gap-2 flex-wrap">
        <button
          v-if="!currentPlan.className || currentPlan.className === 'Vincular turma posteriormente no estúdio'"
          @click="openStudioTurmaModal"
          class="text-xs font-bold text-brand-700 hover:text-brand-900 bg-brand-50 hover:bg-brand-100 border border-brand-300 px-3 py-1 rounded-full cursor-pointer transition-all flex items-center gap-1.5 shadow-2xs"
        >
          <Users class="w-3.5 h-3.5 text-brand-600" />
          <span>Vincular Turma</span>
        </button>

        <span class="text-xs font-bold text-emerald-800 bg-emerald-100/90 px-3 py-1 rounded-full border border-emerald-300">
          {{ currentPlan.inclusionRating }}
        </span>
      </div>
    </div>

    <!-- Painel de Campos Específicos do Tipo de Planejamento -->
    <div
      v-if="formattedCustomFields.length > 0"
      class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-3"
    >
      <div class="flex items-center justify-between border-b border-pastel-border/70 pb-2.5">
        <div>
          <h4 class="text-xs font-black uppercase tracking-wider text-stone-900">
            Estrutura Específica do Planejamento ({{ currentPlan.type || 'Mensal / Semanal' }})
          </h4>
          <p class="text-[11px] text-pastel-muted">
            Campos exclusivos preenchidos na montagem deste tipo de planejamento
          </p>
        </div>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
        <div
          v-for="field in formattedCustomFields"
          :key="field.key"
          :class="[
            'p-3 rounded-xl bg-pastel-surface/50 border border-pastel-border space-y-1',
            field.key === 'documentoAdaptadoCompleto' ? 'md:col-span-2 bg-emerald-50/50 border-emerald-200' : ''
          ]"
        >
          <span class="text-[10.5px] font-black uppercase tracking-wider text-brand-800 block">
            {{ field.label }}
          </span>
          <p class="text-xs text-stone-700 leading-relaxed whitespace-pre-line">
            {{ field.value }}
          </p>
        </div>
      </div>
    </div>

    <!-- Barra de Adaptação IA dos Momentos do Estúdio -->
    <div class="bg-gradient-to-r from-brand-50 via-amber-50/60 to-emerald-50/60 p-4 rounded-2xl border border-brand-200 flex flex-col md:flex-row md:items-center justify-between gap-3">
      <div class="space-y-0.5">
        <h4 class="text-xs font-black text-stone-900 flex items-center gap-1.5">
          <Sparkles class="w-4 h-4 text-brand-600" />
          <span>Deseja ADAPTAR os momentos deste planejamento para um estudante específico?</span>
        </h4>
        <p class="text-[11px] text-stone-600">
          Digite o nome do estudante cadastrado (ex: Lucas Gabriel, Beatriz, Enzo) para a JESS gerar adaptações em cada momento abaixo.
        </p>
      </div>
      <div class="flex flex-col sm:flex-row items-stretch sm:items-center gap-2">
        <datalist id="studio-students-list">
          <option v-for="st in students" :key="st.id" :value="st.name">
            {{ st.name }} ({{ st.inclusiveProfile || (st.hasSpecialNeeds ? 'PEI' : 'Desenvolvimento Regular') }} - {{ st.className || 'Turma' }})
          </option>
        </datalist>
        <input
          v-model="studioStudentQuery"
          list="studio-students-list"
          type="text"
          placeholder="Digite ou selecione o aluno cadastrado..."
          class="bg-white border border-brand-300 px-3 py-1.5 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-600 min-w-[240px]"
        />
        <button
          @click="adaptStudioMomentsWithAi"
          :disabled="isStudioAdapting || !studioStudentQuery.trim()"
          class="px-4 py-1.5 rounded-xl bg-brand-600 hover:bg-brand-700 disabled:opacity-50 text-white text-xs font-bold shadow-xs transition-all cursor-pointer whitespace-nowrap"
        >
          {{ isStudioAdapting ? 'Adaptando com IA...' : 'Adaptar com JESS' }}
        </button>
      </div>
    </div>

    <!-- Alerta caso o aluno não tenha características de PEI descritas -->
    <div
      v-if="studioStudentWarning"
      class="p-3 rounded-xl bg-rose-50 border border-rose-300 text-rose-800 text-xs font-semibold flex items-center gap-2"
    >
      <AlertCircle class="w-4 h-4 text-rose-600 flex-shrink-0" />
      <span>{{ studioStudentWarning }}</span>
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
              class="p-1.5 rounded-lg text-rose-500 hover:text-rose-700 hover:bg-rose-50 border border-transparent hover:border-rose-200 transition-colors cursor-pointer"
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

          <!-- Adaptação PEI gerada pela JESS para o momento -->
          <div
            v-if="moment.studentAdaptation"
            class="bg-indigo-50/70 rounded-xl p-3.5 border border-indigo-200 space-y-2"
          >
            <p class="text-[11px] font-bold text-indigo-800 uppercase tracking-wider flex items-center gap-1.5">
              <Sparkles class="w-3.5 h-3.5 text-indigo-600" />
              <span>Adaptação PEI neste Momento ({{ selectedAdaptStudent?.name || 'Aluno' }})</span>
            </p>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-2 text-[11px]">
              <div class="bg-white p-2.5 rounded-lg border border-indigo-100">
                <span class="font-bold text-indigo-900 block mb-0.5">1. Acesso e Material</span>
                <p class="text-stone-700 leading-relaxed">{{ moment.studentAdaptation.adaptacaoAcessoMaterial }}</p>
              </div>
              <div class="bg-white p-2.5 rounded-lg border border-indigo-100">
                <span class="font-bold text-indigo-900 block mb-0.5">2. Cognitiva e Complexidade</span>
                <p class="text-stone-700 leading-relaxed">{{ moment.studentAdaptation.adaptacaoCognitivaComplexidade }}</p>
              </div>
              <div class="bg-white p-2.5 rounded-lg border border-indigo-100">
                <span class="font-bold text-indigo-900 block mb-0.5">3. Engajamento e Comportamento</span>
                <p class="text-stone-700 leading-relaxed">{{ moment.studentAdaptation.adaptacaoEngajamentoComportamento }}</p>
              </div>
            </div>
            <p v-if="moment.studentAdaptation.procedimentoPraticoProfessor" class="text-[11px] text-indigo-950 bg-indigo-100/70 px-3 py-2 rounded-lg font-medium">
              <strong>Procedimento Prático:</strong> {{ moment.studentAdaptation.procedimentoPraticoProfessor }}
            </p>
          </div>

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
            class="px-4 py-1.5 bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white text-xs font-bold rounded-xl shadow-md shadow-emerald-600/20 cursor-pointer transition-all"
          >
            Salvar
          </button>
        </div>
      </div>
    </div>

    <!-- Modal: Vincular Turma no Estúdio -->
    <div
      v-if="isStudioBindModalOpen"
      class="fixed inset-0 bg-stone-900/50 backdrop-blur-xs z-50 flex items-center justify-center p-4 overflow-y-auto"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-md w-full p-6 space-y-4 animate-in fade-in zoom-in-95 duration-200">
        <div class="flex items-center justify-between border-b border-pastel-border pb-3">
          <div class="flex items-center gap-2">
            <div class="w-8 h-8 rounded-xl bg-brand-100 text-brand-700 flex items-center justify-center">
              <Users class="w-4 h-4" />
            </div>
            <h3 class="text-sm font-black text-stone-900">Vincular Turma ao Planejamento</h3>
          </div>
          <button @click="isStudioBindModalOpen = false" class="p-1.5 rounded-xl text-stone-400 hover:text-stone-700 cursor-pointer">
            <X class="w-4 h-4" />
          </button>
        </div>

        <div class="space-y-3">
          <p class="text-xs text-stone-600">
            Selecione uma das turmas cadastradas para associar a este planejamento:
          </p>

          <div v-if="studioClasses.length > 0" class="space-y-2">
            <select
              v-model="studioSelectedTurmaId"
              class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option value="" disabled>Selecione uma turma...</option>
              <option v-for="c in studioClasses" :key="c.id" :value="c.id">
                {{ c.name }} - {{ c.shift }} ({{ c.grade }})
              </option>
            </select>
          </div>

          <div v-else class="p-3 bg-amber-50 rounded-xl border border-amber-200 text-xs text-amber-800">
            Nenhuma turma cadastrada no momento. Cadastre uma turma no menu Gestão de Turmas.
          </div>
        </div>

        <div class="pt-3 border-t border-pastel-border flex items-center justify-end gap-2">
          <button
            type="button"
            @click="isStudioBindModalOpen = false"
            class="px-4 py-2 text-xs font-bold text-stone-600 rounded-xl hover:bg-stone-50 cursor-pointer"
          >
            Cancelar
          </button>
          <button
            type="button"
            :disabled="!studioSelectedTurmaId || studioClasses.length === 0"
            @click="confirmStudioTurmaBinding"
            class="px-5 py-2 bg-brand-600 hover:bg-brand-700 disabled:opacity-50 active:scale-95 text-white font-bold text-xs rounded-xl shadow-md shadow-brand-600/20 cursor-pointer transition-all flex items-center gap-1.5"
          >
            <Check class="w-4 h-4" />
            <span>Salvar Vínculo</span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { planejamentosApi, turmasApi, iaApi } from '../services/api'
import { useStudents } from '../composables/useStudents'
import { useModalDialog } from '../composables/useModalDialog'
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
  BookmarkPlus,
  AlertCircle,
  Users,
  Check,
  X
} from 'lucide-vue-next'

defineEmits(['toggle-context-panel'])

const route = useRoute()
const { students, fetchStudents } = useStudents()
const { alertSuccess, alertDanger, alertWarning } = useModalDialog()

const selectedPeriod = ref('1º Bimestre - Semana 4')
const selectedSubject = ref('Ciências da Natureza')
const selectedAxis = ref('EF05CI02 - Cadeias Alimentares')
const studioStudentQuery = ref('')
const isStudioAdapting = ref(false)

const currentPlan = ref({
  id: 'plan-01',
  title: 'Ecossistemas Brasileiros e Biodiversidade Adaptada',
  subject: 'Ciências da Natureza',
  period: '1º Bimestre - Semana 4',
  type: 'Mensal / Semanal',
  className: '5º Ano A',
  axisBncc: 'EF05CI02 - Cadeias Alimentares e Relações Ecológicas',
  status: 'Em Execução',
  inclusionRating: 'Totalmente Adaptado (3 Alunos PEI)',
  totalDuration: '90 minutos (2 aulas)',
  customFields: {},
  moments: []
})

const customFieldLabels = {
  // 1. Anual
  identificacao: 'Identificação (Escola, Professor, Disciplina, Ano/Série)',
  objetivosGerais: 'Objetivos Gerais da Disciplina para o Ano',
  competenciasBncc: 'Competências e Habilidades (BNCC)',
  conteudosEixos: 'Conteúdos Programáticos em Eixos Temáticos',
  metodologiaGeral: 'Metodologia Geral ao Longo do Ano',
  sistemaAvaliacao: 'Sistema Geral de Avaliação (Diagnóstica, Formativa e Somativa)',
  referenciasBibliograficas: 'Referências Bibliográficas',
  // 2. Bimestral / Trimestral
  objetivosEspecificos: 'Objetivos Específicos para o Bimestre/Trimestre',
  detalhamentoConteudos: 'Detalhamento dos Conteúdos Abordados',
  cronogramaSemanas: 'Cronograma Básico de Distribuição pelas Semanas Úteis',
  estrategiasMetodologicas: 'Estratégias Metodológicas Específicas do Período',
  instrumentosAvaliacao: 'Instrumentos e Datas de Avaliação',
  criteriosPesosAvaliacao: 'Critérios de Avaliação e Pesos',
  // 3. Mensal / Semanal
  divisaoSemanalConteudos: 'Divisão Exata de Conteúdos por Dia da Semana e Turma',
  revisaoAjusteRitmo: 'Adaptação de Ritmo / Revisão da Semana Anterior',
  materiaisLivrosPaginas: 'Páginas de Livros Didáticos, Apostilas e Textos de Apoio',
  tarefasExtraclasse: 'Tarefas de Casa ou Atividades Extraclasse',
  previsaoRecursosFisicos: 'Previsão de Recursos Físicos e Reservas',
  // 4. Diário / Plano de Aula
  temaAula: 'Tema Específico da Aula',
  objetivoAprendizagem: 'Objetivo de Aprendizagem da Aula',
  cronogramaInternoTempo: 'Tempo Estimado para Cada Etapa (Cronograma Interno)',
  passoIntroducao: 'Passo a Passo: Engajamento Inicial (Introdução)',
  passoDesenvolvimento: 'Passo a Passo: Desenvolvimento (Explicação e Prática)',
  passoConclusao: 'Passo a Passo: Fechamento (Sistematização)',
  recursosDidaticos: 'Recursos Didáticos da Aula',
  avaliacaoRapidaAula: 'Avaliação Rápida da Aula',
  // 5. PEI
  equipeColaborativa: 'Equipe Colaborativa Envolvida',
  dadosHistoricoAluno: 'Dados e Histórico do Estudante',
  avaliacaoLinhaBase: 'Avaliação Inicial (Linha de Base)',
  objetivosIndividuaisPorte: 'Objetivos Individuais (Curto, Médio e Longo Prazo / Porte)',
  metodologiasAdaptadas: 'Metodologias Adaptadas',
  tecnologiaAssistiva: 'Tecnologia Assistiva Prescrita',
  criteriosAvaliacaoPei: 'Critérios de Avaliação Específicos do PEI',
  cronogramaRevisaoPei: 'Cronograma de Revisão do PEI',
  documentoAdaptadoCompleto: 'Documento Completo Consolidado (Planejamento + Procedimentos + Adaptações PEI)'
}

function findStudent(queryOrTarget) {
  if (!queryOrTarget) return null
  const q = String(queryOrTarget).trim().toLowerCase()
  const clean = q
    .replace(/^individual\s*\(/i, '')
    .replace(/\s*-\s*(pei|geral)\)$/i, '')
    .split(' - ')[0]
    .trim()

  return (
    students.value.find(s => {
      const name = (s.name || '').toLowerCase()
      return (
        name === q ||
        name === clean ||
        (clean.length >= 3 && name.includes(clean)) ||
        (clean.length >= 3 && q.includes(name)) ||
        String(s.id).toLowerCase() === q ||
        String(s.numericId) === q
      )
    }) || null
  )
}

function hasSufficientPeiCharacteristics(student) {
  if (!student) return false

  const hasSpecial = Boolean(
    student.hasSpecialNeeds ||
    student.isPei ||
    student.possui_necessidades_especificas
  )

  const profile = String(student.inclusiveProfile || '').trim().toLowerCase()
  const isTypical =
    !profile ||
    profile === 'desenvolvimento típico' ||
    profile === 'regular' ||
    profile === 'típico'

  const pei = student.peiDetails || {}

  const hasBarriers =
    (Array.isArray(pei.barriers) && pei.barriers.length > 0) ||
    (Array.isArray(student.barriers) && student.barriers.length > 0) ||
    Boolean(student.peiBarriers && String(student.peiBarriers).trim())

  const hasAssistive =
    (Array.isArray(pei.assistiveTech) && pei.assistiveTech.length > 0) ||
    (Array.isArray(student.assistiveTech) && student.assistiveTech.length > 0) ||
    Boolean(student.peiAssistive && String(student.peiAssistive).trim())

  const cidStr = String(
    pei.cid || student.cid || student.peiCid || student.cid_codigo || ''
  ).trim().toLowerCase()
  const hasCid = Boolean(
    cidStr &&
    !cidStr.includes('em avaliação') &&
    !cidStr.includes('não informado') &&
    cidStr.length > 1
  )

  const hasAdaptations = Boolean(
    (pei.adaptations &&
      (pei.adaptations.methodology ||
        pei.adaptations.evaluation ||
        pei.adaptations.accessibility)) ||
    (student.peiSkills && String(student.peiSkills).trim())
  )

  const hasPeiRecord = Boolean(student.peiId || student.pei_id)

  if (!hasSpecial && isTypical && !hasBarriers && !hasAssistive && !hasCid && !hasAdaptations && !hasPeiRecord) {
    return false
  }

  return Boolean(hasBarriers || hasAssistive || hasCid || hasAdaptations || (!isTypical && hasSpecial))
}

const studioStudentWarning = computed(() => {
  const q = studioStudentQuery.value.trim()
  if (!q) return ''
  const st = findStudent(q)
  if (!st) return ''
  if (!hasSufficientPeiCharacteristics(st)) {
    return 'esse aluno não possuí informações suficientes para que possamos realizar o pei'
  }
  return ''
})

async function adaptStudioMomentsWithAi() {
  const query = studioStudentQuery.value.trim()
  if (!query) return

  const matched = findStudent(query)
  if (matched && !hasSufficientPeiCharacteristics(matched)) {
    alertDanger(
      'Não é possível realizar a adaptação PEI',
      'esse aluno não possuí informações suficientes para que possamos realizar o pei'
    )
    return
  }

  isStudioAdapting.value = true
  try {
    const res = await iaApi.adaptPlanning(currentPlan.value, query)
    if (res.adaptedMoments && Array.isArray(res.adaptedMoments) && res.adaptedMoments.length > 0) {
      currentPlan.value.moments = res.adaptedMoments
    }
    if (res.completeDocumentMarkdown) {
      if (!currentPlan.value.customFields) currentPlan.value.customFields = {}
      currentPlan.value.customFields.documentoAdaptadoCompleto = res.completeDocumentMarkdown
    }
    if (res.student?.name) {
      currentPlan.value.inclusionRating = `Adaptado com IA para ${res.student.name} (${res.student.inclusiveProfile})`
    }
  } catch (err) {
    console.error('Erro ao adaptar no estúdio:', err)
    const errorMsg = err?.response?.data?.message || err?.message || ''
    if (errorMsg.includes('não possuí informações suficientes')) {
      alertDanger('Atenção', 'esse aluno não possuí informações suficientes para que possamos realizar o pei')
    } else {
      alertDanger('Erro na Adaptação', 'Ocorreu um erro ao comunicar com a IA para adaptar os momentos.')
    }
  } finally {
    isStudioAdapting.value = false
  }
}

const formattedCustomFields = computed(() => {
  const cf = currentPlan.value?.customFields || {}
  return Object.entries(cf)
    .filter(([, val]) => Boolean(val && String(val).trim()))
    .map(([key, val]) => ({
      key,
      label: customFieldLabels[key] || key,
      value: val
    }))
})

async function loadPlan() {
  const planId = route.params.id || 'plan-01'
  try {
    const data = await planejamentosApi.getById(planId)
    if (data) {
      currentPlan.value = data
      if (data.period) selectedPeriod.value = data.period
      if (data.subject) selectedSubject.value = data.subject
      if (data.axisBncc) selectedAxis.value = data.axisBncc
    }
  } catch (err) {
    try {
      const list = await planejamentosApi.list()
      if (list && list.length > 0) {
        const full = await planejamentosApi.getById(list[0].id)
        currentPlan.value = full
      }
    } catch (e) {
      console.error('Erro ao buscar plano no estúdio:', e)
    }
  }
}

const studioClasses = ref([])
const studioSelectedTurmaId = ref('')
const isStudioBindModalOpen = ref(false)

async function loadStudioClasses() {
  try {
    const list = await turmasApi.list()
    studioClasses.value = Array.isArray(list) ? list : []
  } catch (err) {
    console.error('Erro ao carregar turmas no estúdio:', err)
  }
}

function openStudioTurmaModal() {
  if (studioClasses.value.length > 0) {
    studioSelectedTurmaId.value = studioClasses.value[0].id
  } else {
    studioSelectedTurmaId.value = ''
  }
  isStudioBindModalOpen.value = true
}

async function confirmStudioTurmaBinding() {
  if (!studioSelectedTurmaId.value) return
  const found = studioClasses.value.find(c => c.id === studioSelectedTurmaId.value || String(c.id) === String(studioSelectedTurmaId.value))
  if (!found) return

  try {
    await planejamentosApi.updateTurma(currentPlan.value.id, found.id)
    currentPlan.value.className = found.name
    isStudioBindModalOpen.value = false
    await alertSuccess({
      title: 'Turma Vinculada',
      message: `O planejamento foi vinculado com sucesso à turma ${found.name}!`
    })
  } catch (err) {
    console.error('Erro ao vincular turma no estúdio:', err)
    await alertDanger({
      title: 'Erro ao Vincular Turma',
      message: err.message || 'Não foi possível vincular a turma selecionada.'
    })
  }
}

onMounted(() => {
  loadPlan()
  fetchStudents()
  loadStudioClasses()
})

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
