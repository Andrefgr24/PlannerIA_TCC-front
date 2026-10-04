<template>
  <div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 bg-white p-5 rounded-2xl border border-pastel-border shadow-soft">
      <div>
        <div class="flex items-center gap-2">
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Acompanhamento Pedagógico</h2>
          <span class="text-xs font-bold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-700">
            Timelines & Evidências
          </span>
        </div>
        <p class="text-xs text-pastel-muted mt-0.5">
          Linha do tempo cronológica de turmas e estudantes, histórico de procedimentos e compartilhamento de relatórios.
        </p>
      </div>

      <div class="flex items-center gap-1.5 p-1 bg-pastel-surface rounded-xl border border-pastel-border flex-shrink-0">
        <button
          @click="activeTab = 'turma'"
          :class="[
            'px-3.5 py-2 rounded-lg text-xs font-bold transition-all flex items-center gap-2',
            activeTab === 'turma'
              ? 'bg-white text-brand-700 shadow-sm'
              : 'text-stone-600 hover:text-brand-600'
          ]"
        >
          <Users class="w-4 h-4" />
          <span>Timeline de Turma</span>
        </button>
        <button
          @click="activeTab = 'aluno'"
          :class="[
            'px-3.5 py-2 rounded-lg text-xs font-bold transition-all flex items-center gap-2',
            activeTab === 'aluno'
              ? 'bg-white text-brand-700 shadow-sm'
              : 'text-stone-600 hover:text-brand-600'
          ]"
        >
          <UserCheck class="w-4 h-4" />
          <span>Timeline do Aluno</span>
        </button>
        <button
          @click="activeTab = 'acoes'"
          :class="[
            'px-3.5 py-2 rounded-lg text-xs font-bold transition-all flex items-center gap-2',
            activeTab === 'acoes'
              ? 'bg-white text-brand-700 shadow-sm'
              : 'text-stone-600 hover:text-brand-600'
          ]"
        >
          <Share2 class="w-4 h-4" />
          <span>Compartilhar & Exportar</span>
        </button>
      </div>
    </div>

    <div v-if="activeTab === 'turma'" class="space-y-6">
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-6">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-pastel-border/70 pb-4">
          <div>
            <h3 class="font-black text-base text-stone-900">Feed Cronológico da Turma</h3>
            <p class="text-xs text-pastel-muted">Registro contínuo de necessidades de adaptação do coletivo e atividades aplicadas</p>
          </div>

          <div class="flex items-center gap-3">
            <select
              v-model="selectedClassId"
              class="bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-bold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option value="5a">5º Ano A - Matutino (3 Alunos com PEI)</option>
              <option value="5b">5º Ano B - Matutino (2 Alunos com PEI)</option>
              <option value="6b">6º Ano B - Vespertino (2 Alunos com PEI)</option>
            </select>
          </div>
        </div>

        <div class="relative pl-6 sm:pl-8 space-y-6 before:absolute before:left-3 sm:before:left-4 before:top-3 before:bottom-3 before:w-0.5 before:bg-brand-200">
          <div
            v-for="event in classTimelineEvents"
            :key="event.id"
            class="relative group"
          >
            <div
              :class="[
                'absolute -left-6 sm:-left-8 top-1.5 w-6 h-6 rounded-full border-4 border-white flex items-center justify-center text-white shadow-xs',
                event.type === 'coletivo' ? 'bg-amber-500' : 'bg-brand-500'
              ]"
            >
              <span class="w-2 h-2 rounded-full bg-white"></span>
            </div>

            <div class="bg-pastel-surface/40 hover:bg-white border border-pastel-border hover:border-brand-300 p-4 sm:p-5 rounded-2xl shadow-soft transition-all space-y-3">
              <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                <div class="flex items-center gap-2">
                  <span
                    :class="[
                      'text-[10px] uppercase font-black px-2.5 py-0.5 rounded-full',
                      event.type === 'coletivo'
                        ? 'bg-amber-100 text-amber-800'
                        : 'bg-brand-100 text-brand-800'
                    ]"
                  >
                    {{ event.tag }}
                  </span>
                  <h4 class="text-xs font-black text-stone-900">{{ event.title }}</h4>
                </div>
                <span class="text-[11px] font-bold text-stone-400">{{ event.date }}</span>
              </div>

              <p class="text-xs text-stone-700 leading-relaxed">
                {{ event.description }}
              </p>

              <div class="pt-2 border-t border-pastel-border/60 flex flex-wrap items-center gap-2 text-[11px] text-stone-500">
                <span class="font-bold text-stone-700">Adaptações Aplicadas:</span>
                <span
                  v-for="ad in event.appliedAdaptations"
                  :key="ad"
                  class="px-2 py-0.5 rounded-md bg-white border border-pastel-border text-stone-600 font-medium text-[10.5px]"
                >
                  {{ ad }}
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-else-if="activeTab === 'aluno'" class="space-y-6">
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-6">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-pastel-border/70 pb-4">
          <div>
            <h3 class="font-black text-base text-stone-900">Feed Individual de Evolução do Aluno</h3>
            <p class="text-xs text-pastel-muted">Histórico de adaptações realizadas, o que deu certo/errado e cumprimento de metas</p>
          </div>

          <div class="flex items-center gap-3">
            <select
              v-model="selectedStudentId"
              class="bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-bold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option value="alu-01">Lucas Gabriel Oliveira (TEA - Nível 1)</option>
              <option value="alu-02">Beatriz Vasconcelos (Baixa Visão)</option>
              <option value="alu-03">Enzo Rodrigues Santos (TDAH Misto)</option>
            </select>
          </div>
        </div>

        <div class="p-4 rounded-2xl bg-amber-50/70 border border-amber-200/80 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
          <div class="flex items-center gap-3">
            <div class="w-12 h-12 rounded-2xl bg-brand-500 text-white flex items-center justify-center font-black text-base shadow-sm">
              {{ activeStudentData.initials }}
            </div>
            <div>
              <h4 class="font-black text-sm text-stone-900">{{ activeStudentData.name }}</h4>
              <p class="text-xs text-amber-800 font-semibold">{{ activeStudentData.profile }} &bull; {{ activeStudentData.className }}</p>
            </div>
          </div>

          <div class="flex items-center gap-4">
            <div>
              <span class="text-[10px] uppercase font-bold text-stone-500 block">Metas Cumpridas</span>
              <span class="text-lg font-black text-emerald-700 block">{{ activeStudentData.goalsCompleted }} de {{ activeStudentData.totalGoals }} metas</span>
            </div>
            <div class="w-24 bg-stone-200 h-2.5 rounded-full overflow-hidden">
              <div
                class="bg-emerald-500 h-full rounded-full transition-all duration-500"
                :style="{ width: `${(activeStudentData.goalsCompleted / activeStudentData.totalGoals) * 100}%` }"
              ></div>
            </div>
          </div>
        </div>

        <div class="relative pl-6 sm:pl-8 space-y-6 before:absolute before:left-3 sm:before:left-4 before:top-3 before:bottom-3 before:w-0.5 before:bg-brand-200">
          <div
            v-for="entry in studentTimelineEntries"
            :key="entry.id"
            class="relative group"
          >
            <div
              :class="[
                'absolute -left-6 sm:-left-8 top-1.5 w-6 h-6 rounded-full border-4 border-white flex items-center justify-center text-white shadow-xs',
                entry.overallResult === 'success' ? 'bg-emerald-500' : 'bg-amber-500'
              ]"
            >
              <Check v-if="entry.overallResult === 'success'" class="w-3 h-3" />
              <AlertTriangle v-else class="w-3 h-3" />
            </div>

            <div class="bg-pastel-surface/40 hover:bg-white border border-pastel-border hover:border-brand-300 p-4 sm:p-5 rounded-2xl shadow-soft transition-all space-y-3">
              <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                <div>
                  <h4 class="text-xs font-black text-stone-900">{{ entry.adaptation }}</h4>
                  <p class="text-[11px] text-stone-500">{{ entry.context }}</p>
                </div>
                <span class="text-[11px] font-bold text-stone-400">{{ entry.date }}</span>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div class="p-3 rounded-xl bg-emerald-50/70 border border-emerald-200/80 space-y-1">
                  <div class="flex items-center gap-1.5 text-emerald-800">
                    <CheckCircle2 class="w-4 h-4 text-emerald-600" />
                    <span class="text-xs font-black">O que deu certo:</span>
                  </div>
                  <p class="text-xs text-emerald-900 leading-relaxed">
                    {{ entry.workedWell }}
                  </p>
                </div>

                <div class="p-3 rounded-xl bg-amber-50/70 border border-amber-200/80 space-y-1">
                  <div class="flex items-center gap-1.5 text-amber-800">
                    <AlertCircle class="w-4 h-4 text-amber-600" />
                    <span class="text-xs font-black">O que deu errado / Ajustar:</span>
                  </div>
                  <p class="text-xs text-amber-900 leading-relaxed">
                    {{ entry.needsAdjustment }}
                  </p>
                </div>
              </div>

              <div class="pt-2 border-t border-pastel-border/60 flex items-center justify-between text-xs">
                <span class="text-stone-500 font-medium">Impacto na Meta do PEI:</span>
                <span class="font-bold text-brand-700">{{ entry.goalImpact }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-else-if="activeTab === 'acoes'" class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex items-center gap-3 border-b border-pastel-border/70 pb-3">
          <div class="w-10 h-10 rounded-xl bg-brand-100 text-brand-700 flex items-center justify-center">
            <Share2 class="w-5 h-5" />
          </div>
          <div>
            <h3 class="font-black text-base text-stone-900">Compartilhar Evolução</h3>
            <p class="text-xs text-pastel-muted">Conceda acesso à coordenação, especialista AEE ou família</p>
          </div>
        </div>

        <form @submit.prevent="shareProgress" class="space-y-4">
          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Aluno ou Turma Alvo
            </label>
            <select
              v-model="shareForm.target"
              class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option value="Lucas Gabriel Oliveira (5º A)">Lucas Gabriel Oliveira (5º Ano A)</option>
              <option value="Beatriz Vasconcelos (5º A)">Beatriz Vasconcelos (5º Ano A)</option>
              <option value="Turma 5º Ano A Completa">Turma 5º Ano A Completa</option>
            </select>
          </div>

          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              E-mail do Destinatário
            </label>
            <input
              v-model="shareForm.email"
              required
              type="email"
              placeholder="Ex: coordenacao@escola.edu.br ou especialista.aee@escola.com"
              class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            />
          </div>

          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Nível de Acesso
            </label>
            <div class="grid grid-cols-2 gap-3">
              <button
                type="button"
                @click="shareForm.role = 'read'"
                :class="[
                  'py-2 px-3 rounded-xl border text-xs font-bold text-left transition-all',
                  shareForm.role === 'read'
                    ? 'border-brand-500 bg-brand-50 text-brand-800 ring-2 ring-brand-500/20'
                    : 'border-pastel-border bg-pastel-surface/40 text-stone-600'
                ]"
              >
                Visualizador
                <span class="block text-[10px] text-stone-400 font-normal">Somente leitura de relatórios</span>
              </button>
              <button
                type="button"
                @click="shareForm.role = 'collaborator'"
                :class="[
                  'py-2 px-3 rounded-xl border text-xs font-bold text-left transition-all',
                  shareForm.role === 'collaborator'
                    ? 'border-brand-500 bg-brand-50 text-brand-800 ring-2 ring-brand-500/20'
                    : 'border-pastel-border bg-pastel-surface/40 text-stone-600'
                ]"
              >
                Colaborador
                <span class="block text-[10px] text-stone-400 font-normal">Pode registrar evidências</span>
              </button>
            </div>
          </div>

          <button
            type="submit"
            class="w-full py-2.5 rounded-xl bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold shadow-md shadow-brand-500/20 transition-all flex items-center justify-center gap-2"
          >
            <Send class="w-4 h-4" />
            <span>Enviar Acesso por E-mail</span>
          </button>
        </form>
      </div>

      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex items-center gap-3 border-b border-pastel-border/70 pb-3">
          <div class="w-10 h-10 rounded-xl bg-emerald-100 text-emerald-700 flex items-center justify-center">
            <FileDown class="w-5 h-5" />
          </div>
          <div>
            <h3 class="font-black text-base text-stone-900">Exportar Relatório</h3>
            <p class="text-xs text-pastel-muted">Gere documentos consolidados em PDF ou DOCX com parecer técnico</p>
          </div>
        </div>

        <form @submit.prevent="exportReport" class="space-y-4">
          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Modelo do Relatório
            </label>
            <select
              v-model="exportForm.template"
              class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option value="pei_completo">Relatório Bimestral Consolidado do PEI</option>
              <option value="scores_adaptacoes">Dossiê de Eficácia de Adaptações e Score</option>
              <option value="timeline_turma">Relatório de Dinâmica e Acessibilidade da Turma</option>
            </select>
          </div>

          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Formato de Exportação
            </label>
            <div class="grid grid-cols-2 gap-3">
              <button
                type="button"
                @click="exportForm.format = 'pdf'"
                :class="[
                  'py-2 px-3 rounded-xl border text-xs font-bold flex items-center justify-center gap-2 transition-all',
                  exportForm.format === 'pdf'
                    ? 'border-brand-500 bg-brand-50 text-brand-800 ring-2 ring-brand-500/20'
                    : 'border-pastel-border bg-pastel-surface/40 text-stone-600'
                ]"
              >
                <FileText class="w-4 h-4 text-rose-600" />
                <span>Documento PDF (.pdf)</span>
              </button>
              <button
                type="button"
                @click="exportForm.format = 'docx'"
                :class="[
                  'py-2 px-3 rounded-xl border text-xs font-bold flex items-center justify-center gap-2 transition-all',
                  exportForm.format === 'docx'
                    ? 'border-brand-500 bg-brand-50 text-brand-800 ring-2 ring-brand-500/20'
                    : 'border-pastel-border bg-pastel-surface/40 text-stone-600'
                ]"
              >
                <FileText class="w-4 h-4 text-blue-600" />
                <span>Editável Word (.docx)</span>
              </button>
            </div>
          </div>

          <div class="space-y-2 pt-1">
            <label class="flex items-center gap-2 text-xs font-semibold text-stone-700">
              <input type="checkbox" v-model="exportForm.includeScores" class="rounded text-brand-500" />
              <span>Incluir Scores de Adaptações e Histórico O que Deu Certo/Errado</span>
            </label>
            <label class="flex items-center gap-2 text-xs font-semibold text-stone-700">
              <input type="checkbox" v-model="exportForm.includeSignatures" class="rounded text-brand-500" />
              <span>Incluir Campo de Assinatura do Especialista AEE e Família</span>
            </label>
          </div>

          <button
            type="submit"
            class="w-full py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold shadow-md shadow-emerald-600/20 transition-all flex items-center justify-center gap-2"
          >
            <Download class="w-4 h-4" />
            <span>Gerar e Baixar Relatório</span>
          </button>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import {
  Users,
  UserCheck,
  Share2,
  Check,
  AlertTriangle,
  CheckCircle2,
  AlertCircle,
  FileDown,
  FileText,
  Download,
  Send
} from 'lucide-vue-next'

const activeTab = ref('turma')
const selectedClassId = ref('5a')
const selectedStudentId = ref('alu-01')

const classTimelineEvents = ref([
  {
    id: 'cte-1',
    date: '14 de Março de 2026',
    title: 'Aula de Ciências: Construção de Cadeia Alimentar em Grupos',
    type: 'atividade',
    tag: 'Atividade Aplicada',
    description: 'Atividade prática utilizando fichas ilustradas e cartolinas com alto contraste. Alunos com apoio sensorial trabalharam em duplas estruturadas.',
    appliedAdaptations: [
      'Agrupamento em duplas produtivas',
      'Cartões visuais com código de cores',
      'Pausa programada aos 25 minutos'
    ]
  },
  {
    id: 'cte-2',
    date: '11 de Março de 2026',
    title: 'Ajuste Acústico da Sala e Transições Suaves',
    type: 'coletivo',
    tag: 'Necessidade Coletiva',
    description: 'Identificada sobrecarga sonora durante troca de cadernos. Adotado sinal sonoro suave de sino tibetano para avisar transição com 3 minutos de antecedência.',
    appliedAdaptations: [
      'Sinalizador de transição antecipada',
      'Rotina visual do quadro atualizada'
    ]
  },
  {
    id: 'cte-3',
    date: '06 de Março de 2026',
    title: 'Avaliação Formativa com Múltiplas Formas de Resposta',
    type: 'atividade',
    tag: 'Atividade Aplicada',
    description: 'Proposta avaliativa permitindo entrega em texto, mapa mental ou áudio gravado. 100% de adesão com melhora significativa na autoeficácia.',
    appliedAdaptations: [
      'Enunciados reduzidos e objetivos',
      'Tempo estendido opcional'
    ]
  }
])

const activeStudentData = ref({
  name: 'Lucas Gabriel Oliveira',
  initials: 'LG',
  profile: 'TEA - Nível 1 de Suporte',
  className: '5º Ano A',
  goalsCompleted: 2,
  totalGoals: 3
})

const studentTimelineEntries = ref([
  {
    id: 'ste-1',
    date: '13 de Março de 2026',
    adaptation: 'Uso do Time Timer para Atividade Autônoma de Matemática',
    context: 'Aula de Resolução de Problemas com Frações',
    overallResult: 'success',
    workedWell: 'Lucas manteve o foco durante 24 minutos contínuos ao visualizar o disco vermelho diminuindo.',
    needsAdjustment: 'Precisou de apoio no minuto final para aceitar o encerramento sem frustração.',
    goalImpact: 'Meta 1 atingida (Foco autônomo superior a 20 minutos)'
  },
  {
    id: 'ste-2',
    date: '09 de Março de 2026',
    adaptation: 'Trabalho em Grupo com Divisão de Funções',
    context: 'Aula de Geografia - Mapa Regional',
    overallResult: 'warning',
    workedWell: 'Desempenhou com perfeição a função de organizar os adesivos e marcadores.',
    needsAdjustment: 'Ambiente com muitas vozes simultâneas gerou agitação motora aos 15 minutos.',
    goalImpact: 'Em progresso na Meta 2 (Interação mediada com pares)'
  },
  {
    id: 'ste-3',
    date: '03 de Março de 2026',
    adaptation: 'Cartão de Pausa e Espaço de Descompressão',
    context: 'Momento Coletivo de Leitura Oral',
    overallResult: 'success',
    workedWell: 'Lucas entregou o cartão de pausa de forma autônoma sem episódios de crise.',
    needsAdjustment: 'Garantir que a almofada sensorial esteja sempre disponível no canto da sala.',
    goalImpact: 'Meta 3 consolidada (Comunicação de sobrecarga)'
  }
])

const shareForm = ref({
  target: 'Lucas Gabriel Oliveira (5º A)',
  email: '',
  role: 'read'
})

const exportForm = ref({
  template: 'pei_completo',
  format: 'pdf',
  includeScores: true,
  includeSignatures: true
})

function shareProgress() {
  alert(`Convite de acesso enviado com sucesso para ${shareForm.value.email} com permissão de ${shareForm.value.role}!`)
  shareForm.value.email = ''
}

function exportReport() {
  alert(`Gerando relatório ${exportForm.value.template.toUpperCase()} em formato .${exportForm.value.format.toUpperCase()}... O download iniciará em instantes.`)
}
</script>
