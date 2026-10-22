<template>
  <aside
    :class="[
      'bg-white border-l border-pastel-border flex flex-col flex-shrink-0 transition-all duration-300 ease-in-out z-20 shadow-drawer relative',
      isOpen ? 'w-[360px]' : 'w-0 overflow-hidden border-l-0'
    ]"
  >
    <div v-if="isOpen" class="h-full flex flex-col w-[360px]">
      <div class="p-4 border-b border-pastel-border flex items-center justify-between bg-pastel-sand">
        <div class="flex items-center gap-2">
          <div class="w-7 h-7 rounded-lg bg-brand-100 flex items-center justify-center text-brand-700">
            <Sparkles class="w-4 h-4" />
          </div>
          <div>
            <h3 class="text-sm font-bold text-stone-800">Painel Contextual</h3>
            <p class="text-[11px] text-pastel-muted">Recursos, GED & Diretrizes PEI</p>
          </div>
        </div>
        <button
          @click="$emit('close')"
          class="p-1.5 rounded-lg text-stone-400 hover:text-stone-700 hover:bg-stone-100 transition-colors"
        >
          <X class="w-4 h-4" />
        </button>
      </div>

      <div class="px-4 pt-3 border-b border-pastel-border bg-white">
        <div class="flex gap-1 p-1 bg-pastel-surface rounded-xl text-xs font-semibold text-stone-600">
          <button
            v-for="tab in tabs"
            :key="tab.id"
            @click="activeTab = tab.id"
            :class="[
              'flex-1 py-1.5 px-2 rounded-lg transition-all text-center truncate',
              activeTab === tab.id
                ? 'bg-white text-brand-700 shadow-sm font-bold border border-pastel-border'
                : 'hover:text-stone-900'
            ]"
          >
            {{ tab.label }}
          </button>
        </div>
      </div>

      <div class="flex-1 overflow-y-auto p-4 space-y-4">
        <div v-if="activeTab === 'resources'" class="space-y-3">
          <div class="flex items-center justify-between">
            <span class="text-xs font-bold text-stone-700 uppercase tracking-wider">Recursos Assistivos</span>
            <span class="text-[11px] text-brand-600 font-medium">4 disponíveis</span>
          </div>

          <div
            v-for="resource in assistResources"
            :key="resource.id"
            class="p-3.5 rounded-xl border border-pastel-border hover:border-brand-300 hover:shadow-soft transition-all bg-white group"
          >
            <div class="flex items-start justify-between gap-2 mb-2">
              <span class="text-xs font-bold text-stone-800 group-hover:text-brand-700 transition-colors">
                {{ resource.title }}
              </span>
              <span class="text-[10px] font-bold px-2 py-0.5 rounded bg-brand-50 text-brand-700 border border-brand-200">
                {{ resource.type }}
              </span>
            </div>
            <p class="text-[11px] text-stone-600 leading-relaxed mb-3">
              {{ resource.description }}
            </p>
            <div class="flex items-center justify-between pt-2 border-t border-stone-100">
              <span class="text-[10px] text-stone-400">Recomendado para: {{ resource.target }}</span>
              <button
                @click="$emit('insert-resource', resource)"
                class="text-xs font-bold text-brand-600 hover:text-brand-800 flex items-center gap-1 group-hover:underline"
              >
                <span>Inserir</span>
                <PlusCircle class="w-3.5 h-3.5" />
              </button>
            </div>
          </div>
        </div>

        <div v-else-if="activeTab === 'ged'" class="space-y-3">
          <div class="flex items-center justify-between">
            <span class="text-xs font-bold text-stone-700 uppercase tracking-wider">Templates GED</span>
            <span class="text-[11px] text-brand-600 font-medium">{{ gedItems.length }} modelos</span>
          </div>

          <div
            v-for="item in gedItems"
            :key="item.id"
            class="p-3.5 rounded-xl border border-pastel-border bg-pastel-sand/40 hover:bg-white hover:border-brand-300 transition-all space-y-2"
          >
            <div class="flex items-start justify-between gap-2">
              <div class="flex items-center gap-2">
                <FileText class="w-4 h-4 text-brand-500" />
                <span class="text-xs font-bold text-stone-800">{{ item.title }}</span>
              </div>
            </div>
            <div v-if="item.studentName" class="flex items-center gap-1.5 text-[10.5px] text-brand-800 font-semibold bg-brand-50/80 px-2 py-0.5 rounded-md border border-brand-200">
              <User class="w-3 h-3 text-brand-600 flex-shrink-0" />
              <span class="truncate">{{ item.studentName }}</span>
            </div>
            <div class="flex items-center gap-2 text-[11px] text-stone-500">
              <span class="px-1.5 py-0.5 bg-white border border-stone-200 rounded text-[10px]">{{ item.format }}</span>
              <span>&bull;</span>
              <span>{{ item.tag }}</span>
            </div>
            <button
              @click="$emit('apply-template', item)"
              class="w-full mt-2 py-1.5 bg-white border border-brand-200 hover:bg-brand-500 hover:text-white text-brand-700 font-bold rounded-lg text-xs transition-all flex items-center justify-center gap-1.5"
            >
              <Copy class="w-3.5 h-3.5" />
              <span>Usar Estrutura</span>
            </button>
          </div>
        </div>

        <div v-else-if="activeTab === 'pei'" class="space-y-3">
          <div class="flex items-center justify-between">
            <span class="text-xs font-bold text-stone-700 uppercase tracking-wider">Alunos com PEI na Turma</span>
            <span class="text-[11px] font-bold text-brand-700 bg-brand-100 px-2 py-0.5 rounded-full">{{ peiStudents.length }} Alunos</span>
          </div>

          <div
            v-for="student in peiStudents"
            :key="student.id"
            class="p-3.5 rounded-xl border border-brand-200/80 bg-pastel-peach/20 space-y-2.5"
          >
            <div class="flex items-center gap-2.5">
              <div class="w-8 h-8 rounded-full bg-brand-200 border border-brand-300 flex items-center justify-center font-extrabold text-xs text-brand-900">
                {{ student.initials }}
              </div>
              <div>
                <h4 class="text-xs font-bold text-stone-800">{{ student.name }}</h4>
                <span class="text-[10px] font-semibold text-brand-700 bg-brand-100/80 px-1.5 py-0.5 rounded">
                  {{ student.inclusiveProfile }}
                </span>
              </div>
            </div>

            <div class="text-[11px] space-y-1.5 text-stone-600 bg-white/80 p-2.5 rounded-lg border border-pastel-border/80">
              <div>
                <span class="font-bold text-stone-700">Adaptação Metodológica: </span>
                <span>{{ student.peiDetails?.adaptations?.methodology || student.methodology || 'Adaptação multimodal DUA' }}</span>
              </div>
              <div>
                <span class="font-bold text-stone-700">Recurso Essencial: </span>
                <span class="text-brand-800 font-medium">{{ student.peiDetails?.assistiveTech?.[0] || 'Recurso de acessibilidade da Central GED' }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="p-4 border-t border-pastel-border bg-pastel-sand/60">
        <div class="flex items-center justify-between text-xs">
          <span class="text-stone-600 font-medium">Assistente de Inclusão IA</span>
          <span class="px-2 py-0.5 rounded bg-emerald-100 text-emerald-800 font-bold text-[10px]">Pronto</span>
        </div>
      </div>
    </div>
  </aside>
</template>

<script setup>
import { ref, computed } from 'vue'
import {
  Sparkles,
  X,
  FileText,
  Copy,
  PlusCircle,
  User
} from 'lucide-vue-next'
import { useGed } from '../composables/useGed'
import { useStudents } from '../composables/useStudents'

const props = defineProps({
  isOpen: {
    type: Boolean,
    default: true
  },
  classId: {
    type: [String, Number],
    default: null
  }
})

defineEmits(['close', 'insert-resource', 'apply-template'])

const { documents: gedItems } = useGed()
const { peiStudents: allPeiStudents } = useStudents()

const activeTab = ref('resources')

const tabs = [
  { id: 'resources', label: 'Recursos' },
  { id: 'ged', label: 'Central GED' },
  { id: 'pei', label: 'Alunos PEI' }
]

const peiStudents = computed(() => {
  if (props.classId) {
    return allPeiStudents.value.filter(s => s.classId === props.classId || s.turmaId === props.classId)
  }
  return allPeiStudents.value
})

const assistResources = [
  {
    id: 'res-1',
    title: 'Rotina Visual com Cartões PECS',
    type: 'Comunicação Aumentativa',
    description: 'Sequenciamento temporal das etapas da aula em pictogramas coloridos de alta clareza.',
    target: 'TEA / Dificuldade Atencional'
  },
  {
    id: 'res-2',
    title: 'Time Timer Digital Projetável',
    type: 'Organização Temporal',
    description: 'Cronômetro visual de contagem regressiva em disco vermelho para reduzir ansiedade de transição.',
    target: 'TEA / TDAH'
  },
  {
    id: 'res-3',
    title: 'Ficha com Fonte Ampliada 22pt & Alto Contraste',
    type: 'Acessibilidade Visual',
    description: 'Diagramação especial com tipografia sem serifa e espaçamento de linhas 1.8.',
    target: 'Baixa Visão'
  },
  {
    id: 'res-4',
    title: 'Glossário Científico em LIBRAS',
    type: 'Acessibilidade Linguística',
    description: 'Vídeos curtos com os sinais dos termos de ecologia e cadeia alimentar.',
    target: 'Surdez'
  }
]
</script>
