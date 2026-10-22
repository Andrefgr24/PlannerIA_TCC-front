<template>
  <div class="space-y-6">
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
      <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft flex items-center gap-4">
        <div class="w-12 h-12 rounded-2xl bg-brand-50 border border-brand-100 flex items-center justify-center text-brand-600 flex-shrink-0">
          <Users class="w-6 h-6" />
        </div>
        <div>
          <p class="text-xs font-semibold text-pastel-muted">Total de Estudantes</p>
          <div class="flex items-baseline gap-2 mt-0.5">
            <span class="text-2xl font-black text-stone-900">{{ students.length }}</span>
            <span class="text-[11px] font-bold text-emerald-600 bg-emerald-50 px-1.5 py-0.5 rounded">{{ classes.length }} Turmas Ativas</span>
          </div>
        </div>
      </div>

      <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft flex items-center gap-4">
        <div class="w-12 h-12 rounded-2xl bg-amber-50 border border-amber-100 flex items-center justify-center text-amber-600 flex-shrink-0">
          <Sparkles class="w-6 h-6" />
        </div>
        <div>
          <p class="text-xs font-semibold text-pastel-muted">Estudantes com PEI</p>
          <div class="flex items-baseline gap-2 mt-0.5">
            <span class="text-2xl font-black text-stone-900">{{ peiStudents.length }}</span>
            <span class="text-[11px] font-bold text-amber-700 bg-amber-50 px-1.5 py-0.5 rounded">{{ peiPercentage }}% do corpo discente</span>
          </div>
        </div>
      </div>

      <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft flex items-center gap-4">
        <div class="w-12 h-12 rounded-2xl bg-orange-50 border border-orange-100 flex items-center justify-center text-orange-600 flex-shrink-0">
          <CheckCircle2 class="w-6 h-6" />
        </div>
        <div>
          <p class="text-xs font-semibold text-pastel-muted">Índice Médio de Adaptação</p>
          <div class="flex items-baseline gap-2 mt-0.5">
            <span class="text-2xl font-black text-stone-900">{{ averageAdaptationRate }}</span>
            <span class="text-[11px] font-bold text-emerald-600 bg-emerald-50 px-1.5 py-0.5 rounded">Métrica Real</span>
          </div>
        </div>
      </div>

      <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft flex items-center gap-4">
        <div class="w-12 h-12 rounded-2xl bg-rose-50 border border-rose-100 flex items-center justify-center text-rose-600 flex-shrink-0">
          <Layers class="w-6 h-6" />
        </div>
        <div>
          <p class="text-xs font-semibold text-pastel-muted">Planos DUA Validados</p>
          <div class="flex items-baseline gap-2 mt-0.5">
            <span class="text-2xl font-black text-stone-900">{{ totalPlansCount }}</span>
            <span class="text-[11px] font-bold text-brand-700 bg-brand-50 px-1.5 py-0.5 rounded">Cobertura Ativa</span>
          </div>
        </div>
      </div>
    </div>

    <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft">
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <h2 class="text-lg font-black text-stone-900 tracking-tight">Gestão de Turmas</h2>
          <p class="text-xs text-pastel-muted mt-0.5">Acompanhamento dos vínculos de alunos, docentes e métricas de acessibilidade</p>
        </div>

        <router-link
          to="/cadastrar"
          class="flex items-center gap-2 px-4 py-2 bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white font-bold text-xs rounded-xl shadow-md shadow-emerald-600/20 transition-all cursor-pointer"
        >
          <Plus class="w-4 h-4" />
          <span>Nova Turma</span>
        </router-link>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div
          v-for="cls in classes"
          :key="cls.id"
          class="bg-pastel-surface/60 rounded-2xl border border-pastel-border p-5 hover:border-brand-300 hover:shadow-soft transition-all flex flex-col justify-between"
        >
          <div>
            <div class="flex items-start justify-between mb-3">
              <div>
                <div class="flex items-center gap-1.5 flex-wrap">
                  <span class="text-[10px] font-extrabold uppercase tracking-wider text-brand-700 bg-brand-100 px-2 py-0.5 rounded">
                    {{ cls.shift }}
                  </span>
                  <span class="text-[10px] font-extrabold uppercase tracking-wider text-stone-600 bg-stone-100 px-2 py-0.5 rounded">
                    {{ cls.networkType || 'Rede Pública' }}
                  </span>
                </div>
                <h3 class="text-base font-black text-stone-900 mt-1.5">{{ cls.name }}</h3>
                <p class="text-xs text-stone-500 font-medium">{{ cls.grade }}</p>
              </div>

              <div class="text-right">
                <span class="text-2xl font-black text-stone-900">{{ cls.totalStudents }}</span>
                <span class="text-[11px] text-pastel-muted block">alunos matriculados</span>
                <span v-if="cls.capacity" class="text-[10px] text-stone-400 block font-medium">Capacidade: {{ cls.capacity }}</span>
              </div>
            </div>

            <!-- Descrição cadastrada da turma -->
            <div v-if="cls.characteristics" class="p-3 bg-white/80 rounded-xl border border-pastel-border/80 text-xs text-stone-600 leading-relaxed mb-3">
              <span class="text-[10px] font-bold uppercase tracking-wider text-stone-400 block mb-0.5">Descrição da Turma:</span>
              <p class="italic line-clamp-3">{{ cls.characteristics }}</p>
            </div>

            <div class="p-3.5 bg-white rounded-xl border border-pastel-border mb-4 space-y-2.5">
              <div class="flex items-center justify-between text-xs">
                <span class="text-stone-600 font-medium">Alunos com PEI:</span>
                <span class="font-bold text-brand-700 bg-brand-50 px-2 py-0.5 rounded border border-brand-100">
                  {{ cls.peiStudentsCount }} Alunos
                </span>
              </div>

              <div class="flex items-center justify-between text-xs">
                <span class="text-stone-600 font-medium">Taxa de Adaptação:</span>
                <span class="font-bold text-emerald-700">{{ cls.adaptationRate }}%</span>
              </div>

              <div class="w-full bg-stone-100 rounded-full h-2 overflow-hidden">
                <div
                  class="bg-gradient-to-r from-brand-400 to-emerald-500 h-2 rounded-full transition-all duration-500"
                  :style="{ width: cls.adaptationRate + '%' }"
                ></div>
              </div>

              <div v-if="cls.peiCategoriesSummary && cls.peiCategoriesSummary.length > 0" class="pt-2 border-t border-stone-100 flex flex-wrap gap-1">
                <span
                  v-for="cat in cls.peiCategoriesSummary"
                  :key="cat"
                  class="text-[10px] font-semibold px-2 py-0.5 rounded-md bg-stone-100 text-stone-700"
                >
                  {{ cat }}
                </span>
              </div>
            </div>

            <div class="space-y-2 mb-4">
              <span class="text-xs font-bold text-stone-700 uppercase tracking-wider block">Equipe Docente</span>
              <div
                v-for="teacher in cls.teachers"
                :key="teacher.name"
                class="flex items-center gap-2.5 p-2 bg-white rounded-xl border border-stone-100"
              >
                <div class="w-7 h-7 rounded-full bg-brand-100 border border-brand-200 flex items-center justify-center font-bold text-[10px] text-brand-800">
                  {{ teacher.initials }}
                </div>
                <div class="min-w-0 flex-1">
                  <p class="text-xs font-bold text-stone-800 truncate">{{ teacher.name }}</p>
                  <p class="text-[10px] text-pastel-muted truncate">{{ teacher.role }}</p>
                </div>
              </div>
            </div>
          </div>

          <div class="pt-3 border-t border-stone-200/80 flex items-center justify-between gap-2">
            <span class="text-[11px] text-stone-500 font-medium">{{ cls.plansCount }} planejamentos ativos</span>
            <div class="flex items-center gap-1.5">
              <button
                type="button"
                @click="confirmDeleteClass(cls)"
                class="p-1.5 text-stone-400 hover:text-rose-600 hover:bg-rose-50 rounded-lg transition-colors cursor-pointer"
                title="Excluir turma"
              >
                <Trash2 class="w-4 h-4" />
              </button>
              <button
                type="button"
                @click="selectedClass = cls"
                class="px-3.5 py-1.5 bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold rounded-lg transition-all flex items-center gap-1.5 shadow-sm cursor-pointer"
              >
                <span>Gerenciar Turma</span>
                <ChevronRight class="w-3.5 h-3.5" />
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal Gerenciar Turma -->
    <div
      v-if="selectedClass"
      class="fixed inset-0 bg-stone-900/40 backdrop-blur-sm z-50 flex items-center justify-center p-4"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-3xl w-full max-h-[85vh] flex flex-col overflow-hidden animate-in fade-in zoom-in-95 duration-200">
        <div class="p-5 bg-pastel-sand border-b border-pastel-border flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-brand-500 flex items-center justify-center text-white">
              <GraduationCap class="w-5 h-5" />
            </div>
            <div>
              <h3 class="text-base font-bold text-stone-900">Gerenciar Turma: {{ selectedClass.name }}</h3>
              <p class="text-xs text-pastel-muted">{{ selectedClass.shift }} &bull; {{ selectedClass.grade }} &bull; {{ selectedClass.networkType || 'Rede Pública' }}</p>
            </div>
          </div>
          <button @click="selectedClass = null" class="p-2 rounded-xl text-stone-400 hover:text-stone-700 hover:bg-stone-100">
            <X class="w-5 h-5" />
          </button>
        </div>

        <div v-if="selectedClass.characteristics" class="px-6 pt-4 pb-1">
          <div class="p-3 bg-amber-50/60 rounded-xl border border-amber-200/70 text-xs text-amber-900 leading-relaxed">
            <span class="font-bold block text-[10.5px] uppercase tracking-wider text-amber-800 mb-0.5">Descrição Cadastrada da Turma:</span>
            {{ selectedClass.characteristics }}
          </div>
        </div>

        <div class="p-6 overflow-y-auto space-y-3 flex-1">
          <div class="flex items-center justify-between pb-2 border-b border-pastel-border/60">
            <span class="text-xs font-bold text-stone-700 uppercase tracking-wider">
              Estudantes Matriculados ({{ classStudents.length }})
            </span>
            <span class="text-xs text-emerald-700 font-bold bg-emerald-50 px-2 py-0.5 rounded border border-emerald-200">
              Taxa de Adaptação da Turma: {{ selectedClass.adaptationRate }}%
            </span>
          </div>

          <div v-if="classStudents.length > 0" class="space-y-2.5">
            <div
              v-for="st in classStudents"
              :key="st.id"
              class="flex flex-col sm:flex-row sm:items-center justify-between p-3.5 rounded-xl border border-pastel-border bg-pastel-surface/40 hover:bg-white hover:border-brand-300 transition-all gap-3"
            >
              <div class="flex items-center gap-3">
                <!-- Ícone baseado no vínculo (PEI / Regular) -->
                <div
                  v-if="st.hasSpecialNeeds"
                  class="w-10 h-10 rounded-xl bg-amber-100 border border-amber-300 flex items-center justify-center font-bold text-amber-800 flex-shrink-0"
                  title="Estudante com Vínculo Inclusivo (PEI)"
                >
                  <Sparkles class="w-5 h-5 text-amber-600" />
                </div>
                <div
                  v-else
                  class="w-10 h-10 rounded-xl bg-blue-50 border border-blue-200 flex items-center justify-center font-bold text-blue-800 flex-shrink-0"
                  title="Estudante com Vínculo Regular"
                >
                  <GraduationCap class="w-5 h-5 text-blue-600" />
                </div>

                <div>
                  <h4 class="text-xs font-bold text-stone-900">{{ st.name }}</h4>
                  <p class="text-[11px] text-stone-500">Resp: {{ st.guardian ? st.guardian.split(' - ')[0] : 'Não informado' }}</p>
                </div>
              </div>

              <div class="flex items-center justify-between sm:justify-end gap-3 flex-shrink-0">
                <div class="text-right">
                  <span
                    v-if="st.hasSpecialNeeds"
                    class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-amber-100 text-amber-800 border border-amber-200 block"
                  >
                    {{ st.inclusiveProfile || 'PEI Ativo' }}
                  </span>
                  <span v-else class="text-[10px] font-semibold px-2 py-0.5 rounded-full bg-stone-100 text-stone-600 block">
                    Desenvolvimento Típico
                  </span>
                </div>

                <!-- Botão para levar à tela do aluno em específico -->
                <button
                  type="button"
                  @click="goToStudentDetail(st)"
                  class="px-3 py-1.5 bg-brand-500 hover:bg-brand-600 text-white rounded-lg text-xs font-bold transition-all flex items-center gap-1.5 shadow-xs cursor-pointer flex-shrink-0"
                  title="Acessar ficha detalhada e PEI deste aluno"
                >
                  <span>Ver Ficha do Aluno</span>
                  <ArrowRight class="w-3.5 h-3.5" />
                </button>
              </div>
            </div>
          </div>
          <div v-else class="text-center py-8 bg-stone-50 rounded-xl border border-dashed border-stone-200">
            <p class="text-xs font-bold text-stone-600">Nenhum estudante matriculado nesta turma ainda.</p>
            <p class="text-[11px] text-stone-400 mt-0.5">Cadastre estudantes ou importe uma lista na Central de Cadastros.</p>
          </div>
        </div>

        <div class="p-4 bg-pastel-sand border-t border-pastel-border flex items-center justify-between">
          <button
            type="button"
            @click="confirmDeleteClass(selectedClass)"
            class="px-4 py-2 bg-rose-600 hover:bg-rose-700 active:scale-95 text-white text-xs font-bold rounded-xl transition-all shadow-md shadow-rose-600/20 flex items-center gap-1.5 cursor-pointer"
          >
            <Trash2 class="w-4 h-4" />
            <span>Excluir Turma</span>
          </button>

          <button
            type="button"
            @click="selectedClass = null"
            class="px-5 py-2 bg-stone-800 hover:bg-stone-900 text-white text-xs font-bold rounded-xl transition-colors cursor-pointer"
          >
            Fechar
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import {
  Users,
  Sparkles,
  CheckCircle2,
  Layers,
  Plus,
  ChevronRight,
  GraduationCap,
  ArrowRight,
  X,
  Trash2
} from 'lucide-vue-next'
import { turmasApi } from '../services/api'
import { useStudents } from '../composables/useStudents'
import { useModalDialog } from '../composables/useModalDialog'

const router = useRouter()
const classes = ref([])
const selectedClass = ref(null)
const { students, peiStudents, fetchStudents } = useStudents()
const { confirmDanger, alertSuccess, alertDanger } = useModalDialog()

const peiPercentage = computed(() => {
  if (students.value.length === 0) return '0.0'
  return ((peiStudents.value.length / students.value.length) * 100).toFixed(1)
})

const averageAdaptationRate = computed(() => {
  if (classes.value.length === 0) return '0.0%'
  const sum = classes.value.reduce((acc, c) => acc + (Number(c.adaptationRate) || 0), 0)
  return `${(sum / classes.value.length).toFixed(1)}%`
})

const totalPlansCount = computed(() => {
  return classes.value.reduce((acc, c) => acc + (c.plansCount || 0), 0)
})

const classStudents = computed(() => {
  if (!selectedClass.value) return []
  const clsId = selectedClass.value.id
  const clsNumId = selectedClass.value.numericId
  const clsName = selectedClass.value.name
  return students.value.filter(s =>
    s.classId === clsId ||
    s.className === clsName ||
    (clsNumId && (s.turmaDbId === clsNumId || s.classId === `turma-${clsNumId}`))
  )
})

function goToStudentDetail(st) {
  selectedClass.value = null
  router.push({ path: '/estudantes', query: { alunoId: st.id } })
}

async function confirmDeleteClass(cls) {
  if (!cls) return
  const confirmed = await confirmDanger({
    title: 'Excluir Turma',
    message: `Atenção: Tem certeza que deseja excluir a turma "${cls.name}"?\n\nEsta ação removerá todos os estudantes, planejamentos, PEIs e dados vinculados a esta turma no banco de dados.`,
    confirmText: 'Sim, Excluir Turma'
  })
  if (!confirmed) return

  try {
    const targetId = cls.id || cls.numericId
    await turmasApi.delete(targetId)
    if (selectedClass.value && (selectedClass.value.id === cls.id || selectedClass.value.numericId === cls.numericId)) {
      selectedClass.value = null
    }
    await Promise.all([
      loadClasses(),
      fetchStudents()
    ])
    await alertSuccess({
      title: 'Turma Excluída',
      message: `A turma "${cls.name}" e seus registros foram removidos com sucesso.`
    })
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Excluir Turma',
      message: err.message || 'Ocorreu um erro ao tentar excluir a turma. Verifique sua conexão.'
    })
  }
}

async function loadClasses() {
  try {
    const data = await turmasApi.list()
    classes.value = Array.isArray(data) ? data : []
  } catch (err) {
    console.error('Erro ao carregar turmas:', err)
  }
}

onMounted(() => {
  loadClasses()
  fetchStudents()
})
</script>
