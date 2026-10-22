<template>
  <div
    v-if="dialogState.isOpen"
    class="fixed inset-0 z-[9999] flex items-center justify-center p-4 bg-stone-900/60 backdrop-blur-sm animate-in fade-in duration-200"
    @click.self="handleCancel"
  >
    <div
      class="relative w-full max-w-md overflow-hidden rounded-3xl bg-white shadow-2xl border border-pastel-border animate-in zoom-in-95 duration-200"
    >
      <!-- Barra decorativa de realce no topo -->
      <div
        :class="[
          'h-1.5 w-full',
          dialogState.type === 'success' ? 'bg-gradient-to-r from-emerald-500 to-teal-400' :
          dialogState.type === 'danger' ? 'bg-gradient-to-r from-rose-500 to-red-500' :
          dialogState.type === 'warning' ? 'bg-gradient-to-r from-amber-500 to-orange-400' :
          'bg-gradient-to-r from-brand-500 to-brand-400'
        ]"
      />

      <div class="p-6">
        <!-- Botão fechar (X) -->
        <button
          type="button"
          @click="handleCancel"
          class="absolute top-4 right-4 p-1.5 rounded-full text-stone-400 hover:text-stone-700 hover:bg-stone-100 transition-colors"
        >
          <X class="w-4 h-4" />
        </button>

        <!-- Cabeçalho com Ícone Temático -->
        <div class="flex items-start gap-4">
          <div
            :class="[
              'w-12 h-12 rounded-2xl flex items-center justify-center flex-shrink-0 border shadow-xs',
              dialogState.type === 'success' ? 'bg-emerald-50 text-emerald-600 border-emerald-200' :
              dialogState.type === 'danger' ? 'bg-rose-50 text-rose-600 border-rose-200' :
              dialogState.type === 'warning' ? 'bg-amber-50 text-amber-600 border-amber-200' :
              'bg-brand-50 text-brand-600 border-brand-200'
            ]"
          >
            <CheckCircle2 v-if="dialogState.type === 'success'" class="w-6 h-6" />
            <Trash2 v-else-if="dialogState.type === 'danger' && dialogState.cancelText" class="w-6 h-6" />
            <AlertTriangle v-else-if="dialogState.type === 'danger'" class="w-6 h-6" />
            <AlertCircle v-else-if="dialogState.type === 'warning'" class="w-6 h-6" />
            <Sparkles v-else class="w-6 h-6" />
          </div>

          <div class="min-w-0 flex-1 pt-0.5">
            <span
              :class="[
                'inline-block text-[10px] font-extrabold uppercase tracking-wider px-2 py-0.5 rounded-md border mb-1.5',
                dialogState.type === 'success' ? 'bg-emerald-50 text-emerald-700 border-emerald-200' :
                dialogState.type === 'danger' ? 'bg-rose-50 text-rose-700 border-rose-200' :
                dialogState.type === 'warning' ? 'bg-amber-50 text-amber-700 border-amber-200' :
                'bg-brand-50 text-brand-700 border-brand-200'
              ]"
            >
              {{
                dialogState.type === 'success' ? 'Confirmação / Criação' :
                dialogState.type === 'danger' ? 'Ação Crítica / Exclusão' :
                dialogState.type === 'warning' ? 'Atenção' :
                'Notificação Bússola'
              }}
            </span>
            <h3 class="text-base font-black text-stone-900 leading-snug">
              {{ dialogState.title || (dialogState.type === 'success' ? 'Sucesso!' : 'Atenção!') }}
            </h3>
          </div>
        </div>

        <!-- Mensagem com quebra de linha preservada -->
        <div class="mt-3.5 pl-16">
          <p class="text-xs text-stone-600 leading-relaxed whitespace-pre-line font-medium">
            {{ dialogState.message }}
          </p>
        </div>

        <!-- Rodapé de Ações com Realces Padrão da Plataforma -->
        <div class="mt-6 pt-4 border-t border-pastel-border/80 flex items-center justify-end gap-2.5">
          <!-- Botão Cancelar (quando for diálogo de confirmação) -->
          <button
            v-if="dialogState.cancelText"
            type="button"
            @click="handleCancel"
            class="px-4 py-2 bg-stone-100 hover:bg-stone-200 active:scale-95 text-stone-700 text-xs font-bold rounded-xl transition-all border border-stone-200 cursor-pointer"
          >
            {{ dialogState.cancelText }}
          </button>

          <!-- Botão Principal com Realce Específico -->
          <button
            type="button"
            @click="handleConfirm"
            :class="[
              'px-5 py-2.5 text-xs font-bold rounded-xl transition-all shadow-md active:scale-95 flex items-center gap-1.5 cursor-pointer',
              dialogState.type === 'success'
                ? 'bg-emerald-600 hover:bg-emerald-700 text-white shadow-emerald-600/25 ring-2 ring-emerald-500/20' :
              dialogState.type === 'danger'
                ? 'bg-rose-600 hover:bg-rose-700 text-white shadow-rose-600/25 ring-2 ring-rose-500/20' :
              dialogState.type === 'warning'
                ? 'bg-amber-600 hover:bg-amber-700 text-white shadow-amber-600/25' :
                'bg-brand-500 hover:bg-brand-600 text-white shadow-brand-500/25'
            ]"
          >
            <Check v-if="dialogState.type === 'success'" class="w-4 h-4" />
            <Trash2 v-else-if="dialogState.type === 'danger' && dialogState.cancelText" class="w-4 h-4" />
            <span>{{ dialogState.confirmText || 'Entendido' }}</span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { onMounted, onUnmounted } from 'vue'
import {
  CheckCircle2,
  Trash2,
  AlertTriangle,
  AlertCircle,
  Sparkles,
  Check,
  X
} from 'lucide-vue-next'
import { useModalDialog } from '../composables/useModalDialog'

const { dialogState, handleConfirm, handleCancel } = useModalDialog()

function handleKeyDown(e) {
  if (!dialogState.value.isOpen) return
  if (e.key === 'Escape') {
    handleCancel()
  } else if (e.key === 'Enter') {
    handleConfirm()
  }
}

onMounted(() => {
  window.addEventListener('keydown', handleKeyDown)
})

onUnmounted(() => {
  window.removeEventListener('keydown', handleKeyDown)
})
</script>
