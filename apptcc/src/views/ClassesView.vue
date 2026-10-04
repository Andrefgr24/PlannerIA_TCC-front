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
            <span class="text-2xl font-black text-stone-900">78</span>
            <span class="text-[11px] font-bold text-emerald-600 bg-emerald-50 px-1.5 py-0.5 rounded">3 Turmas Ativas</span>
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
            <span class="text-2xl font-black text-stone-900">7</span>
            <span class="text-[11px] font-bold text-amber-700 bg-amber-50 px-1.5 py-0.5 rounded">9.0% do corpo discente</span>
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
            <span class="text-2xl font-black text-stone-900">91.3%</span>
            <span class="text-[11px] font-bold text-emerald-600 bg-emerald-50 px-1.5 py-0.5 rounded">+4.2% bim.</span>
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
            <span class="text-2xl font-black text-stone-900">48</span>
            <span class="text-[11px] font-bold text-brand-700 bg-brand-50 px-1.5 py-0.5 rounded">100% Cobertura</span>
          </div>
        </div>
      </div>
    </div>

    <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft">
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6">
        <div>
          <h2 class="text-lg font-black text-stone-900 tracking-tight">Composição & Gestão de Turmas</h2>
          <p class="text-xs text-pastel-muted mt-0.5">Acompanhamento dos vínculos de alunos, docentes e métricas de acessibilidade</p>
        </div>

        <button class="flex items-center gap-2 px-3.5 py-2 bg-brand-50 hover:bg-brand-100 text-brand-700 font-bold text-xs rounded-xl border border-brand-200 transition-all">
          <Plus class="w-4 h-4" />
          <span>Nova Turma</span>
        </button>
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
                <span class="text-[10px] font-extrabold uppercase tracking-wider text-brand-700 bg-brand-100 px-2 py-0.5 rounded">
                  {{ cls.shift }}
                </span>
                <h3 class="text-base font-black text-stone-900 mt-1.5">{{ cls.name }}</h3>
                <p class="text-xs text-stone-500">{{ cls.room }}</p>
              </div>

              <div class="text-right">
                <span class="text-2xl font-black text-stone-900">{{ cls.totalStudents }}</span>
                <span class="text-[11px] text-pastel-muted block">alunos</span>
              </div>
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
                  class="bg-gradient-to-r from-brand-400 to-emerald-500 h-2 rounded-full"
                  :style="{ width: cls.adaptationRate + '%' }"
                ></div>
              </div>

              <div class="pt-2 border-t border-stone-100 flex flex-wrap gap-1">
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

          <div class="pt-3 border-t border-stone-200/80 flex items-center justify-between">
            <span class="text-[11px] text-stone-500 font-medium">{{ cls.plansCount }} planejamentos ativos</span>
            <button
              @click="selectedClass = cls"
              class="px-3 py-1.5 bg-white border border-pastel-border hover:border-brand-400 hover:text-brand-700 text-stone-700 text-xs font-bold rounded-lg transition-all flex items-center gap-1 shadow-sm"
            >
              <span>Gerenciar Vínculos</span>
              <ChevronRight class="w-3.5 h-3.5" />
            </button>
          </div>
        </div>
      </div>
    </div>

    <div
      v-if="selectedClass"
      class="fixed inset-0 bg-stone-900/40 backdrop-blur-sm z-50 flex items-center justify-center p-4"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-2xl w-full max-h-[85vh] flex flex-col overflow-hidden animate-in fade-in zoom-in-95 duration-200">
        <div class="p-5 bg-pastel-sand border-b border-pastel-border flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-brand-500 flex items-center justify-center text-white">
              <GraduationCap class="w-5 h-5" />
            </div>
            <div>
              <h3 class="text-base font-bold text-stone-900">Estudantes Vinculados - {{ selectedClass.name }}</h3>
              <p class="text-xs text-pastel-muted">{{ selectedClass.shift }} &bull; {{ selectedClass.room }}</p>
            </div>
          </div>
          <button @click="selectedClass = null" class="p-2 rounded-xl text-stone-400 hover:text-stone-700 hover:bg-stone-100">
            <X class="w-5 h-5" />
          </button>
        </div>

        <div class="p-6 overflow-y-auto space-y-3 flex-1">
          <div
            v-for="st in classStudents"
            :key="st.id"
            class="flex items-center justify-between p-3.5 rounded-xl border border-pastel-border bg-pastel-surface/40 hover:bg-white transition-all"
          >
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 rounded-xl bg-brand-100 border border-brand-200 flex items-center justify-center font-bold text-xs text-brand-900">
                {{ st.initials }}
              </div>
              <div>
                <h4 class="text-xs font-bold text-stone-900">{{ st.name }}</h4>
                <p class="text-[11px] text-stone-500">Resp: {{ st.guardian.split(' - ')[0] }}</p>
              </div>
            </div>

            <div class="text-right">
              <span
                v-if="st.hasSpecialNeeds"
                class="text-[10px] font-bold px-2.5 py-1 rounded-full bg-brand-100 text-brand-800 border border-brand-200 block mb-1"
              >
                {{ st.inclusiveProfile }}
              </span>
              <span v-else class="text-[10px] font-medium px-2 py-0.5 rounded bg-stone-100 text-stone-600 block mb-1">
                Regular
              </span>
              <span class="text-[10px] text-pastel-muted">Alergias: {{ st.allergies }}</span>
            </div>
          </div>
        </div>

        <div class="p-4 bg-pastel-sand border-t border-pastel-border text-right">
          <button
            @click="selectedClass = null"
            class="px-5 py-2 bg-stone-800 hover:bg-stone-900 text-white text-xs font-bold rounded-xl transition-colors"
          >
            Fechar Visualização
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import {
  Users,
  Sparkles,
  CheckCircle2,
  Layers,
  Plus,
  ChevronRight,
  GraduationCap,
  X
} from 'lucide-vue-next'
import { initialClasses, initialStudents } from '../data/mockData'

const classes = ref(initialClasses)
const selectedClass = ref(null)

const classStudents = computed(() => {
  if (!selectedClass.value) return []
  return initialStudents.filter(s => s.classId === selectedClass.value.id)
})
</script>
