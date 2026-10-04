<template>
  <div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 bg-white p-5 rounded-2xl border border-pastel-border shadow-soft">
      <div>
        <div class="flex items-center gap-2">
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Estúdio de Planejamento Pedagógico</h2>
          <span class="text-xs font-bold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-700">
            DUA & BNCC
          </span>
        </div>
        <p class="text-xs text-pastel-muted mt-0.5">
          Construa planos estruturados por tipo de ciclo e consulte modelos oficiais na Central GED.
        </p>
      </div>

      <div class="flex items-center gap-1.5 p-1 bg-pastel-surface rounded-xl border border-pastel-border flex-shrink-0">
        <button
          @click="activeTab = 'tipos'"
          :class="[
            'px-3.5 py-2 rounded-lg text-xs font-bold transition-all flex items-center gap-2',
            activeTab === 'tipos'
              ? 'bg-white text-brand-700 shadow-sm'
              : 'text-stone-600 hover:text-brand-600'
          ]"
        >
          <Layers class="w-4 h-4" />
          <span>Tipos de Planejamento</span>
        </button>
        <button
          @click="activeTab = 'ged'"
          :class="[
            'px-3.5 py-2 rounded-lg text-xs font-bold transition-all flex items-center gap-2',
            activeTab === 'ged'
              ? 'bg-white text-brand-700 shadow-sm'
              : 'text-stone-600 hover:text-brand-600'
          ]"
        >
          <FolderArchive class="w-4 h-4" />
          <span>Modelos & GED</span>
        </button>
      </div>
    </div>

    <div v-if="activeTab === 'tipos'" class="space-y-6">
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-4">
        <div>
          <h3 class="font-black text-base text-stone-900">Selecione o Tipo de Planejamento</h3>
          <p class="text-xs text-pastel-muted">Escolha a granularidade temporal ou o protocolo individualizado</p>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3.5">
          <div
            v-for="planType in planningTypes"
            :key="planType.id"
            @click="selectedType = planType.id"
            :class="[
              'p-4 rounded-2xl border-2 transition-all cursor-pointer flex flex-col justify-between gap-3 text-left group',
              selectedType === planType.id
                ? 'border-brand-500 bg-brand-50/70 ring-2 ring-brand-500/20 shadow-soft'
                : 'border-pastel-border bg-white hover:border-brand-300 hover:bg-pastel-surface/40'
            ]"
          >
            <div class="flex items-center justify-between">
              <div :class="['w-10 h-10 rounded-xl flex items-center justify-center font-black transition-transform group-hover:scale-105', planType.colorClass]">
                <component :is="planType.icon" class="w-5 h-5" />
              </div>
              <span
                v-if="selectedType === planType.id"
                class="w-2.5 h-2.5 rounded-full bg-brand-500"
              />
            </div>

            <div>
              <h4 class="font-black text-xs text-stone-900 uppercase tracking-wider">{{ planType.title }}</h4>
              <p class="text-[11px] text-stone-500 mt-1 leading-relaxed">{{ planType.desc }}</p>
            </div>

            <div class="pt-2 border-t border-pastel-border/60 flex items-center justify-between text-[10px] font-bold text-brand-700">
              <span>{{ planType.tag }}</span>
              <span>{{ planType.count }} ativos</span>
            </div>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div class="lg:col-span-2 bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
          <div class="flex items-center justify-between border-b border-pastel-border/70 pb-3">
            <div>
              <h3 class="font-black text-base text-stone-900">
                Criar Planejamento: {{ currentPlanTypeData?.title }}
              </h3>
              <p class="text-xs text-pastel-muted">Formulação guiada com matriz DUA e alinhamento de habilidades</p>
            </div>
            <span class="text-xs font-bold px-3 py-1 rounded-full bg-emerald-50 text-emerald-800 border border-emerald-200">
              DUA Ativo
            </span>
          </div>

          <form @submit.prevent="savePlan" class="space-y-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  Título da Unidade / Sequência
                </label>
                <input
                  v-model="activePlanForm.title"
                  required
                  type="text"
                  placeholder="Ex: Frações e Proporções em Contextos Reais"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  Turma ou Alvo
                </label>
                <select
                  v-model="activePlanForm.classTarget"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                >
                  <option value="5º Ano A - Manhã">5º Ano A - Manhã (3 PEIs)</option>
                  <option value="5º Ano B - Manhã">5º Ano B - Manhã (2 PEIs)</option>
                  <option value="6º Ano B - Tarde">6º Ano B - Tarde (2 PEIs)</option>
                  <option value="Individual (Lucas Gabriel - PEI)">Individual (Lucas Gabriel - PEI)</option>
                  <option value="Individual (Beatriz Vasconcelos - PEI)">Individual (Beatriz Vasconcelos - PEI)</option>
                </select>
              </div>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  Componente Curricular
                </label>
                <select
                  v-model="activePlanForm.subject"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                >
                  <option value="Matemática">Matemática</option>
                  <option value="Língua Portuguesa">Língua Portuguesa</option>
                  <option value="Ciências da Natureza">Ciências da Natureza</option>
                  <option value="História & Geografia">História & Geografia</option>
                  <option value="Arte / Projetos">Arte / Projetos</option>
                </select>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  Habilidades BNCC Relacionadas
                </label>
                <input
                  v-model="activePlanForm.bncc"
                  type="text"
                  placeholder="Ex: EF05MA07, EF05MA08"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>
            </div>

            <div class="space-y-3 pt-2">
              <label class="block text-xs font-black text-brand-900 uppercase tracking-wider">
                Momentos Pedagógicos Baseados no DUA
              </label>

              <div class="grid grid-cols-1 gap-3">
                <div class="p-3.5 rounded-xl border border-brand-200 bg-brand-50/40 space-y-1.5">
                  <div class="flex items-center gap-2">
                    <span class="w-2 h-2 rounded-full bg-brand-500"></span>
                    <span class="text-xs font-black text-brand-900">1. Engajamento & Ativação Prévia</span>
                  </div>
                  <textarea
                    v-model="activePlanForm.moment1"
                    rows="2"
                    placeholder="Estratégia para despertar interesse, contextualizar e acolher a diversidade de perfis..."
                    class="w-full bg-white border border-brand-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-amber-200 bg-amber-50/40 space-y-1.5">
                  <div class="flex items-center gap-2">
                    <span class="w-2 h-2 rounded-full bg-amber-500"></span>
                    <span class="text-xs font-black text-amber-900">2. Representação com Múltiplos Formatos</span>
                  </div>
                  <textarea
                    v-model="activePlanForm.moment2"
                    rows="2"
                    placeholder="Apresentação do conteúdo em diferentes linguagens (visual, tátil, auditiva, texto simplificado)..."
                    class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-emerald-200 bg-emerald-50/40 space-y-1.5">
                  <div class="flex items-center gap-2">
                    <span class="w-2 h-2 rounded-full bg-emerald-500"></span>
                    <span class="text-xs font-black text-emerald-900">3. Ação, Expressão & Avaliação Adaptada</span>
                  </div>
                  <textarea
                    v-model="activePlanForm.moment3"
                    rows="2"
                    placeholder="Opções para o estudante demonstrar o que aprendeu (oral, prancha, desenho, projeto)..."
                    class="w-full bg-white border border-emerald-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>
            </div>

            <div class="pt-3 flex justify-end gap-3 border-t border-pastel-border/70">
              <button
                type="submit"
                class="px-5 py-2.5 rounded-xl bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold shadow-md shadow-brand-500/20 transition-all flex items-center gap-2"
              >
                <Check class="w-4 h-4" />
                <span>Salvar Planejamento</span>
              </button>
            </div>
          </form>
        </div>

        <div class="space-y-4">
          <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
            <h3 class="font-black text-sm text-stone-900">Planos Deste Tipo Criados</h3>

            <div class="space-y-2.5">
              <div
                v-for="p in filteredPlansByType"
                :key="p.id"
                class="p-3.5 rounded-xl border border-pastel-border bg-pastel-surface/40 hover:border-brand-300 transition-all space-y-1.5"
              >
                <div class="flex items-center justify-between">
                  <span class="text-[10px] font-bold px-2 py-0.5 rounded bg-brand-100 text-brand-800">
                    {{ p.classTarget }}
                  </span>
                  <span class="text-[10.5px] font-semibold text-emerald-700">Ativo</span>
                </div>
                <h4 class="text-xs font-black text-stone-900">{{ p.title }}</h4>
                <p class="text-[11px] text-stone-500">{{ p.subject }} &bull; BNCC: {{ p.bncc }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-else-if="activeTab === 'ged'" class="space-y-6">
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-pastel-border/70 pb-4">
          <div>
            <h3 class="font-black text-base text-stone-900">Central GED & Repositório de Modelos</h3>
            <p class="text-xs text-pastel-muted">Armazene e consulte modelos de planejamento, roteiros DUA e fichas de relatório</p>
          </div>

          <div class="flex items-center gap-2 flex-wrap">
            <router-link
              to="/ged"
              class="px-3 py-1.5 rounded-xl bg-gradient-to-r from-brand-500 to-amber-500 hover:from-brand-600 hover:to-amber-600 text-white text-xs font-bold transition-all shadow-xs flex items-center gap-1.5"
            >
              <FolderArchive class="w-3.5 h-3.5" />
              <span>Abrir Central GED Completa</span>
            </router-link>
            <button
              v-for="cat in gedCategories"
              :key="cat"
              @click="selectedGedCategory = cat"
              :class="[
                'px-3 py-1.5 rounded-xl text-xs font-bold transition-all',
                selectedGedCategory === cat
                  ? 'bg-brand-500 text-white shadow-xs'
                  : 'bg-pastel-surface text-stone-600 hover:bg-stone-100'
              ]"
            >
              {{ cat }}
            </button>
          </div>
        </div>

        <div
          @dragover.prevent="isGedDragging = true"
          @dragleave.prevent="isGedDragging = false"
          @drop.prevent="handleGedDrop"
          :class="[
            'border-2 border-dashed rounded-2xl p-6 text-center transition-all cursor-pointer flex flex-col items-center justify-center gap-2',
            isGedDragging
              ? 'border-brand-500 bg-brand-50/80 scale-[1.01]'
              : 'border-pastel-border bg-pastel-surface/40 hover:border-brand-300 hover:bg-pastel-surface'
          ]"
        >
          <input
            ref="gedFileInputRef"
            type="file"
            accept=".docx,.pdf"
            class="hidden"
            @change="handleGedSelect"
          />
          <div class="w-12 h-12 rounded-2xl bg-brand-100 text-brand-600 flex items-center justify-center">
            <UploadCloud class="w-6 h-6" />
          </div>
          <div>
            <p class="text-xs font-bold text-stone-800">
              Adicionar Novo Modelo ao Repositório
            </p>
            <p class="text-[11px] text-pastel-muted mt-0.5">
              Formatos suportados: .DOCX e .PDF (Roteiros, modelos de aula, PEI e relatórios)
            </p>
          </div>
          <button
            type="button"
            @click="$refs.gedFileInputRef.click()"
            class="mt-1 px-3.5 py-1.5 rounded-xl bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold shadow-xs transition-all"
          >
            Selecionar Arquivo
          </button>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          <div
            v-for="file in filteredGedFiles"
            :key="file.id"
            class="p-4 rounded-2xl border border-pastel-border bg-white shadow-soft hover:border-brand-300 transition-all flex flex-col justify-between space-y-3 group"
          >
            <div class="flex items-start justify-between gap-3">
              <div class="flex items-center gap-3">
                <div :class="['w-10 h-10 rounded-xl flex items-center justify-center flex-shrink-0', file.extension === 'pdf' ? 'bg-rose-50 text-rose-600' : 'bg-blue-50 text-blue-600']">
                  <FileText class="w-5 h-5" />
                </div>
                <div>
                  <h4 class="text-xs font-black text-stone-900 group-hover:text-brand-600 transition-colors">
                    {{ file.title }}
                  </h4>
                  <p class="text-[10.5px] text-stone-400 mt-0.5">
                    {{ file.extension.toUpperCase() }} &bull; {{ file.size }} &bull; {{ file.category }}
                  </p>
                </div>
              </div>
            </div>

            <p class="text-[11px] text-stone-600 line-clamp-2">
              {{ file.description }}
            </p>

            <div class="pt-3 border-t border-pastel-border/60 flex items-center justify-between">
              <span class="text-[10px] font-bold text-stone-400">
                Enviado em {{ file.date }}
              </span>
              <button
                @click="downloadSimulated(file)"
                class="px-2.5 py-1 rounded-lg bg-pastel-surface hover:bg-brand-50 text-stone-700 hover:text-brand-700 text-xs font-bold border border-pastel-border transition-colors flex items-center gap-1"
              >
                <Download class="w-3.5 h-3.5" />
                <span>Baixar</span>
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import {
  Layers,
  FolderArchive,
  Calendar,
  CalendarDays,
  CalendarRange,
  UserCheck,
  BookOpen,
  Check,
  UploadCloud,
  FileText,
  Download
} from 'lucide-vue-next'

const activeTab = ref('tipos')
const selectedType = ref('semanal')
const isGedDragging = ref(false)
const gedFileInputRef = ref(null)
const selectedGedCategory = ref('Todos')

const gedCategories = ['Todos', 'Modelos PEI', 'Roteiros DUA', 'Relatórios AEE']

const planningTypes = [
  {
    id: 'anual',
    title: 'Anual',
    desc: 'Metas globais, matriz curricular da BNCC e cronograma do ano letivo.',
    tag: 'Ciclo 2026',
    count: 2,
    icon: CalendarRange,
    colorClass: 'bg-brand-100 text-brand-700'
  },
  {
    id: 'mensal',
    title: 'Mensal',
    desc: 'Unidades temáticas, projetos integradores e blocos de competências.',
    tag: 'Março 2026',
    count: 4,
    icon: CalendarDays,
    colorClass: 'bg-amber-100 text-amber-700'
  },
  {
    id: 'semanal',
    title: 'Semanal',
    desc: 'Rotina detalhada dos dias da semana com diferenciação pedagógica.',
    tag: 'Semana 4',
    count: 6,
    icon: Calendar,
    colorClass: 'bg-orange-100 text-orange-700'
  },
  {
    id: 'pei',
    title: 'PEI',
    desc: 'Sequência centrada exclusivamente nas metas do aluno com suporte.',
    tag: 'Individualizado',
    count: 5,
    icon: UserCheck,
    colorClass: 'bg-emerald-100 text-emerald-700'
  },
  {
    id: 'semanario',
    title: 'Semanário',
    desc: 'Registro diário de aula, anotações de campo e reflexões formativas.',
    tag: 'Registro Diário',
    count: 3,
    icon: BookOpen,
    colorClass: 'bg-rose-100 text-rose-700'
  }
]

const plansList = ref([
  {
    id: 'pl-1',
    type: 'semanal',
    title: 'Frações Visuais e Resolução em Duplas',
    classTarget: '5º Ano A - Manhã',
    subject: 'Matemática',
    bncc: 'EF05MA07'
  },
  {
    id: 'pl-2',
    type: 'semanal',
    title: 'Cadeias Alimentares e Pranchas com Imagens',
    classTarget: '5º Ano A - Manhã',
    subject: 'Ciências da Natureza',
    bncc: 'EF05CI02'
  },
  {
    id: 'pl-3',
    type: 'anual',
    title: 'Matriz Curricular Adaptativa 5º Ano 2026',
    classTarget: '5º Ano A - Manhã',
    subject: 'Polivalente',
    bncc: 'Base BNCC Completa'
  },
  {
    id: 'pl-4',
    type: 'pei',
    title: 'Plano Individual de Comunicação e Foco',
    classTarget: 'Individual (Lucas Gabriel - PEI)',
    subject: 'Educação Especial / AEE',
    bncc: 'Metas PEI TEA'
  },
  {
    id: 'pl-5',
    type: 'mensal',
    title: 'Mês da Água: Sustentabilidade e Mapas Conceituais',
    classTarget: '5º Ano B - Manhã',
    subject: 'Ciências da Natureza',
    bncc: 'EF05CI04'
  }
])

const activePlanForm = ref({
  title: '',
  classTarget: '5º Ano A - Manhã',
  subject: 'Matemática',
  bncc: '',
  moment1: '',
  moment2: '',
  moment3: ''
})

const currentPlanTypeData = computed(() => {
  return planningTypes.find(t => t.id === selectedType.value)
})

const filteredPlansByType = computed(() => {
  return plansList.value.filter(p => p.type === selectedType.value)
})

const gedFiles = ref([
  {
    id: 'ged-1',
    title: 'Modelo_Oficial_PEI_Bussola_2026.docx',
    extension: 'docx',
    category: 'Modelos PEI',
    size: '142 KB',
    description: 'Estrutura com diagnóstico, CID, barreira sensorial e metas de curto/médio prazo.',
    date: '10/03/2026'
  },
  {
    id: 'ged-2',
    title: 'Guia_Pratico_Momentos_DUA.pdf',
    extension: 'pdf',
    category: 'Roteiros DUA',
    size: '1.2 MB',
    description: 'Orientações práticas para engajamento, representação e expressão em sala inclusiva.',
    date: '08/03/2026'
  },
  {
    id: 'ged-3',
    title: 'Relatorio_Evolutivo_AEE_Semestral.docx',
    extension: 'docx',
    category: 'Relatórios AEE',
    size: '88 KB',
    description: 'Ficha padronizada para registro das sessões de Atendimento Educacional Especializado.',
    date: '05/03/2026'
  },
  {
    id: 'ged-4',
    title: 'Matriz_Planejamento_Semanal_Adaptativo.pdf',
    extension: 'pdf',
    category: 'Roteiros DUA',
    size: '340 KB',
    description: 'Grade horária com colunas para diferenciação metodológica e recursos assistivos.',
    date: '01/03/2026'
  }
])

const filteredGedFiles = computed(() => {
  if (selectedGedCategory.value === 'Todos') return gedFiles.value
  return gedFiles.value.filter(f => f.category === selectedGedCategory.value)
})

function savePlan() {
  plansList.value.unshift({
    id: 'pl-' + Date.now(),
    type: selectedType.value,
    title: activePlanForm.value.title,
    classTarget: activePlanForm.value.classTarget,
    subject: activePlanForm.value.subject,
    bncc: activePlanForm.value.bncc || 'Geral'
  })
  activePlanForm.value.title = ''
  activePlanForm.value.bncc = ''
  activePlanForm.value.moment1 = ''
  activePlanForm.value.moment2 = ''
  activePlanForm.value.moment3 = ''
  alert('Planejamento salvo com sucesso!')
}

function handleGedDrop(e) {
  isGedDragging.value = false
  const file = e.dataTransfer?.files?.[0]
  addGedFile(file)
}

function handleGedSelect(e) {
  const file = e.target?.files?.[0]
  addGedFile(file)
}

function addGedFile(file) {
  if (!file) return
  const ext = file.name.split('.').pop().toLowerCase()
  if (!['docx', 'pdf'].includes(ext)) {
    alert('Aceitos somente arquivos .docx e .pdf')
    return
  }
  gedFiles.value.unshift({
    id: 'ged-' + Date.now(),
    title: file.name,
    extension: ext,
    category: 'Modelos PEI',
    size: (file.size / 1024).toFixed(0) + ' KB',
    description: 'Arquivo importado pelo usuário para repositório institucional.',
    date: 'Hoje'
  })
  alert('Arquivo adicionado com sucesso ao repositório GED!')
}

function downloadSimulated(file) {
  alert(`Iniciando download do modelo: ${file.title}`)
}
</script>
