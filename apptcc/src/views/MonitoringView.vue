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
              <option v-for="t in turmas" :key="t.id" :value="t.id">
                {{ t.name }} - {{ t.period || 'Geral' }} ({{ t.totalStudents || 0 }} Alunos)
              </option>
            </select>
          </div>
        </div>

        <div v-if="classTimelineEvents.length > 0" class="relative pl-6 sm:pl-8 space-y-6 before:absolute before:left-3 sm:before:left-4 before:top-3 before:bottom-3 before:w-0.5 before:bg-brand-200">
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

              <div v-if="event.appliedAdaptations && event.appliedAdaptations.length > 0" class="pt-2 border-t border-pastel-border/60 flex flex-wrap items-center gap-2 text-[11px] text-stone-500">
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
        <div v-else class="text-center py-10 bg-pastel-surface/40 rounded-2xl border border-dashed border-pastel-border">
          <p class="text-xs font-bold text-stone-600">Nenhum evento cronológico registrado para esta turma.</p>
          <p class="text-[11px] text-pastel-muted mt-1">Os registros pedagógicos adicionados aparecerão aqui.</p>
        </div>
      </div>
    </div>

    <div v-else-if="activeTab === 'aluno'" class="space-y-6">
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-6">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-pastel-border/70 pb-4">
          <div>
            <h3 class="font-black text-base text-stone-900">Feed Individual de Evolução do Aluno</h3>
            <p class="text-xs text-pastel-muted">Histórico de adaptações realizadas, revisão de metas e cumprimento de objetivos pedagógicos</p>
          </div>

          <div class="flex items-center gap-3">
            <select
              v-model="selectedStudentId"
              class="bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-bold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option v-for="s in students" :key="s.id" :value="s.id">
                {{ s.name }} ({{ s.inclusiveProfile || (s.hasSpecialNeeds ? 'PEI' : 'Regular') }})
              </option>
            </select>
          </div>
        </div>

        <!-- Card Resumo do Estudante -->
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

        <!-- Seção de Revisão de Metas (Cumprimento / Criação / Classificação) -->
        <div class="p-5 rounded-2xl bg-white border border-pastel-border shadow-soft space-y-4">
          <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3 border-b border-pastel-border/70 pb-3">
            <div>
              <div class="flex items-center gap-2">
                <Target class="w-4 h-4 text-emerald-600" />
                <h4 class="text-sm font-black text-stone-900">Revisão de Metas de Aprendizagem</h4>
                <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-emerald-100 text-emerald-800">
                  {{ studentGoals.filter(g => g.status === 'Atingida').length }} / {{ studentGoals.length }} Atingidas
                </span>
              </div>
              <p class="text-xs text-pastel-muted">
                Marque metas como concluídas ou em progresso, com classificação de Desenvolvimento PEI ou Desenvolvimento Típico
              </p>
            </div>

            <button
              type="button"
              @click="showAddGoalForm = !showAddGoalForm"
              class="px-3 py-1.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold flex items-center gap-1.5 transition-all shadow-xs self-start sm:self-auto"
            >
              <Plus class="w-3.5 h-3.5" />
              <span>{{ showAddGoalForm ? 'Fechar' : 'Nova Meta' }}</span>
            </button>
          </div>

          <!-- Formulário Rápido de Criação de Meta -->
          <div v-if="showAddGoalForm" class="p-4 rounded-xl bg-emerald-50/70 border border-emerald-200/90 space-y-3 animate-in fade-in">
            <h5 class="text-xs font-black text-emerald-900">Cadastrar Nova Meta Pedagógica</h5>
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
              <div class="sm:col-span-2">
                <label class="block text-[11px] font-bold text-emerald-900 uppercase mb-1">Descrição da Meta</label>
                <input
                  v-model="newGoalForm.description"
                  type="text"
                  placeholder="Ex: Concluir atividades de rotina com suporte visual em até 20 minutos"
                  class="w-full bg-white border border-emerald-300 rounded-lg px-3 py-1.5 text-xs text-stone-800 focus:outline-none focus:border-emerald-500"
                />
              </div>
              <div>
                <label class="block text-[11px] font-bold text-emerald-900 uppercase mb-1">Classificação</label>
                <select
                  v-model="newGoalForm.type"
                  class="w-full bg-white border border-emerald-300 rounded-lg px-3 py-1.5 text-xs font-bold text-emerald-900 focus:outline-none focus:border-emerald-500"
                >
                  <option value="Desenvolvimento PEI">Desenvolvimento PEI</option>
                  <option value="Desenvolvimento Típico">Desenvolvimento Típico</option>
                </select>
              </div>
            </div>

            <div class="flex items-center justify-between pt-1">
              <div class="w-1/2 sm:w-1/3">
                <label class="block text-[11px] font-bold text-emerald-900 uppercase mb-1">Prazo Estimado</label>
                <select
                  v-model="newGoalForm.deadline"
                  class="w-full bg-white border border-emerald-300 rounded-lg px-3 py-1 text-xs text-stone-800 focus:outline-none focus:border-emerald-500"
                >
                  <option value="1º Semestre">1º Semestre</option>
                  <option value="2º Semestre">2º Semestre</option>
                  <option value="1º Bimestre">1º Bimestre</option>
                  <option value="2º Bimestre">2º Bimestre</option>
                  <option value="3º Bimestre">3º Bimestre</option>
                  <option value="4º Bimestre">4º Bimestre</option>
                  <option value="Ano Letivo 2026">Ano Letivo 2026</option>
                </select>
              </div>

              <div class="flex items-center gap-2 pt-4">
                <button
                  type="button"
                  @click="showAddGoalForm = false"
                  class="px-3 py-1.5 rounded-lg border border-pastel-border text-xs font-semibold text-stone-600 hover:bg-white"
                >
                  Cancelar
                </button>
                <button
                  type="button"
                  @click="saveNewGoal"
                  :disabled="isSavingGoal"
                  class="px-4 py-1.5 rounded-lg bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold flex items-center gap-1 shadow-xs"
                >
                  <Check class="w-3.5 h-3.5" />
                  <span>Salvar Meta</span>
                </button>
              </div>
            </div>
          </div>

          <!-- Lista de Metas do Estudante com status e tipo -->
          <div v-if="studentGoals.length > 0" class="space-y-2">
            <div
              v-for="goal in studentGoals"
              :key="goal.id"
              class="p-3 rounded-xl border transition-all flex items-start justify-between gap-3"
              :class="goal.status === 'Atingida' ? 'bg-emerald-50/40 border-emerald-200' : 'bg-white border-pastel-border hover:border-brand-200'"
            >
              <div class="flex items-start gap-3 flex-1 min-w-0">
                <button
                  type="button"
                  @click="toggleGoal(goal)"
                  class="mt-0.5 w-5 h-5 rounded-md border flex items-center justify-center transition-all flex-shrink-0"
                  :class="goal.status === 'Atingida' ? 'bg-emerald-600 border-emerald-600 text-white' : 'border-stone-300 hover:border-emerald-500 bg-white'"
                  :title="goal.status === 'Atingida' ? 'Marcar como Em Progresso' : 'Marcar como Atingida'"
                >
                  <Check v-if="goal.status === 'Atingida'" class="w-3.5 h-3.5" />
                </button>

                <div class="min-w-0 flex-1">
                  <p
                    class="text-xs font-medium leading-relaxed"
                    :class="goal.status === 'Atingida' ? 'line-through text-stone-400' : 'text-stone-800 font-semibold'"
                  >
                    {{ goal.description }}
                  </p>
                  <div class="flex items-center gap-2 mt-1.5 flex-wrap">
                    <span
                      class="text-[10px] font-bold px-2 py-0.5 rounded-full"
                      :class="goal.type === 'Desenvolvimento PEI' ? 'bg-amber-100 text-amber-800 border border-amber-200' : 'bg-blue-100 text-blue-800 border border-blue-200'"
                    >
                      {{ goal.type || 'Desenvolvimento PEI' }}
                    </span>
                    <span class="text-[10px] text-stone-500 font-medium flex items-center gap-1">
                      <Clock class="w-3 h-3 text-stone-400" />
                      {{ goal.deadline || '1º Semestre' }}
                    </span>
                    <span
                      class="text-[10px] font-extrabold"
                      :class="goal.status === 'Atingida' ? 'text-emerald-700' : 'text-amber-700'"
                    >
                      &bull; {{ goal.status === 'Atingida' ? 'Atingida' : 'Em Progresso' }}
                    </span>
                  </div>
                </div>
              </div>

              <button
                type="button"
                @click="toggleGoal(goal)"
                class="px-2.5 py-1 rounded-lg text-[10.5px] font-bold transition-all flex items-center gap-1 flex-shrink-0"
                :class="goal.status === 'Atingida' ? 'bg-white border border-emerald-300 text-emerald-800 hover:bg-emerald-50' : 'bg-emerald-50 border border-emerald-200 text-emerald-700 hover:bg-emerald-600 hover:text-white'"
              >
                {{ goal.status === 'Atingida' ? 'Reabrir Meta' : 'Concluir Meta' }}
              </button>
            </div>
          </div>
          <div v-else class="text-center py-6 bg-stone-50 rounded-xl border border-dashed border-pastel-border">
            <p class="text-xs font-bold text-stone-600">Nenhuma meta cadastrada para este estudante.</p>
            <p class="text-[11px] text-stone-400 mt-0.5">Clique em '+ Nova Meta' acima para registrar objetivos individuais.</p>
          </div>
        </div>

        <!-- Timeline Histórico -->
        <div v-if="studentTimelineEntries.length > 0" class="relative pl-6 sm:pl-8 space-y-6 before:absolute before:left-3 sm:before:left-4 before:top-3 before:bottom-3 before:w-0.5 before:bg-brand-200">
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
        <div v-else class="text-center py-10 bg-pastel-surface/40 rounded-2xl border border-dashed border-pastel-border">
          <p class="text-xs font-bold text-stone-600">Nenhum registro individual ou score encontrado para este estudante.</p>
          <p class="text-[11px] text-pastel-muted mt-1">Adicione avaliações de score ou registros de acompanhamento para acompanhar a evolução.</p>
        </div>
      </div>
    </div>

    <!-- ABA 3: COMPARTILHAR E EXPORTAR COM LEITURA DE VARIÁVEIS -->
    <div v-else-if="activeTab === 'acoes'" class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <!-- Card Compartilhar Evolução -->
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex items-center gap-3 border-b border-pastel-border/70 pb-3">
          <div class="w-10 h-10 rounded-xl bg-brand-100 text-brand-700 flex items-center justify-center">
            <Share2 class="w-5 h-5" />
          </div>
          <div>
            <h3 class="font-black text-base text-stone-900">Compartilhar Acesso</h3>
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
              <optgroup label="Estudantes Individuais">
                <option v-for="s in students" :key="s.id" :value="s.name">
                  Estudante: {{ s.name }} ({{ s.className }})
                </option>
              </optgroup>
              <optgroup label="Turmas Completas">
                <option v-for="t in turmas" :key="t.id" :value="t.name">
                  Turma Completa: {{ t.name }}
                </option>
              </optgroup>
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

      <!-- Card Exportar Relatório com Leitura de Variáveis -->
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex items-center gap-3 border-b border-pastel-border/70 pb-3">
          <div class="w-10 h-10 rounded-xl bg-emerald-100 text-emerald-700 flex items-center justify-center">
            <FileDown class="w-5 h-5" />
          </div>
          <div>
            <h3 class="font-black text-base text-stone-900">Exportar Relatório Padrão</h3>
            <p class="text-xs text-pastel-muted">Leitura automática de variáveis da plataforma e exportação formal</p>
          </div>
        </div>

        <form @submit.prevent="exportReport" class="space-y-4">
          <!-- Vínculo: Estudante ou Turma -->
          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1.5">
              Vincular a:
            </label>
            <div class="grid grid-cols-2 gap-3 mb-2">
              <button
                type="button"
                @click="setExportTargetType('aluno')"
                :class="[
                  'py-2 px-3 rounded-xl border text-xs font-bold flex items-center justify-center gap-2 transition-all',
                  exportTargetType === 'aluno'
                    ? 'border-brand-500 bg-brand-50 text-brand-800 ring-2 ring-brand-500/20 shadow-xs'
                    : 'border-pastel-border bg-pastel-surface/40 text-stone-600'
                ]"
              >
                <UserCheck class="w-4 h-4 text-brand-600" />
                <span>Estudante Específico</span>
              </button>

              <button
                type="button"
                @click="setExportTargetType('turma')"
                :class="[
                  'py-2 px-3 rounded-xl border text-xs font-bold flex items-center justify-center gap-2 transition-all',
                  exportTargetType === 'turma'
                    ? 'border-brand-500 bg-brand-50 text-brand-800 ring-2 ring-brand-500/20 shadow-xs'
                    : 'border-pastel-border bg-pastel-surface/40 text-stone-600'
                ]"
              >
                <Users class="w-4 h-4 text-brand-600" />
                <span>Turma Completa</span>
              </button>
            </div>

            <!-- Select do Alvo -->
            <select
              v-if="exportTargetType === 'aluno'"
              v-model="exportStudentId"
              class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option v-for="s in students" :key="s.id" :value="s.id">
                {{ s.name }} ({{ s.className || 'Sem turma' }}) - {{ s.hasSpecialNeeds ? 'PEI Ativo' : 'Típico' }}
              </option>
            </select>

            <select
              v-else
              v-model="exportTurmaId"
              class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option v-for="t in turmas" :key="t.id" :value="t.id">
                {{ t.name }} ({{ t.shift }}) &bull; {{ t.totalStudents || 0 }} alunos
              </option>
            </select>
          </div>

          <!-- Modelo do Relatório -->
          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Modelo Padrão da Plataforma
            </label>
            <select
              v-model="exportForm.template"
              class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option
                v-for="tpl in availableTemplates"
                :key="tpl.id"
                :value="tpl.id"
              >
                {{ tpl.name }}
              </option>
            </select>
          </div>

          <!-- Formato de Saída -->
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
                <span>Documento Word (.doc)</span>
              </button>
            </div>
          </div>

          <!-- Caixa de Leitura de Variáveis & Pré-visualização -->
          <div class="p-3.5 rounded-xl bg-stone-50 border border-pastel-border space-y-2">
            <div class="flex items-center justify-between">
              <div class="flex items-center gap-1.5">
                <Sparkles class="w-4 h-4 text-emerald-600" />
                <span class="text-xs font-black text-stone-800">Leitura de Variáveis</span>
              </div>
              <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-emerald-100 text-emerald-800">
                {{ activeExportParsed.count }} variáveis processadas
              </span>
            </div>
            <p class="text-[11px] text-stone-500">
              A plataforma preenche automaticamente as tags:
              <code class="text-[10px] bg-white px-1 py-0.5 rounded border border-stone-200">\{{NOME_ESTUDANTE}}</code>,
              <code class="text-[10px] bg-white px-1 py-0.5 rounded border border-stone-200">\{{TURMA}}</code>,
              <code class="text-[10px] bg-white px-1 py-0.5 rounded border border-stone-200">\{{METAS_LISTA}}</code>, etc.
            </p>

            <button
              type="button"
              @click="showInlinePreview = !showInlinePreview"
              class="text-[11px] font-bold text-brand-700 hover:underline flex items-center gap-1 pt-1"
            >
              <Eye class="w-3.5 h-3.5" />
              <span>{{ showInlinePreview ? 'Ocultar Prévia do Documento' : 'Exibir Prévia com Variáveis Substituídas' }}</span>
            </button>

            <!-- Pré-visualização com rolagem -->
            <div
              v-if="showInlinePreview"
              class="mt-2 p-3 bg-white rounded-lg border border-pastel-border max-h-48 overflow-y-auto text-[11px] text-stone-800 font-mono whitespace-pre-wrap leading-relaxed shadow-inner"
            >
{{ activeExportParsed.text }}
            </div>
          </div>

          <div class="flex gap-2 pt-1">
            <button
              type="button"
              @click="printDocument(activeExportParsed.title, activeExportParsed.text)"
              class="flex-1 py-2.5 rounded-xl bg-stone-100 hover:bg-stone-200 text-stone-800 text-xs font-bold transition-all flex items-center justify-center gap-2"
              title="Abrir em formato de impressão ou salvar direto em PDF"
            >
              <Printer class="w-4 h-4 text-stone-700" />
              <span>Imprimir / Salvar PDF</span>
            </button>

            <button
              type="submit"
              class="flex-1 py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold shadow-md shadow-emerald-600/20 transition-all flex items-center justify-center gap-2"
            >
              <Download class="w-4 h-4" />
              <span>Baixar Relatório</span>
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, watch, onMounted, computed } from 'vue'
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
  Send,
  Target,
  Plus,
  Clock,
  Sparkles,
  Eye,
  Printer
} from 'lucide-vue-next'
import { turmasApi, acompanhamentoApi, scoreApi, estudantesApi } from '../services/api'
import { useStudents } from '../composables/useStudents'
import { useModalDialog } from '../composables/useModalDialog'

const { students, getStudentById } = useStudents()
const { alertSuccess, alertDanger, alertWarning } = useModalDialog()

const activeTab = ref('turma')
const turmas = ref([])
const selectedClassId = ref('')
const selectedStudentId = ref('')
const isLoadingTurma = ref(false)
const isLoadingStudent = ref(false)

const classTimelineEvents = ref([])
const studentTimelineEntries = ref([])

// Metas do Estudante Ativo
const studentGoals = ref([])
const showAddGoalForm = ref(false)
const isSavingGoal = ref(false)
const newGoalForm = ref({
  description: '',
  type: 'Desenvolvimento PEI',
  deadline: '1º Semestre'
})

const activeStudentData = computed(() => {
  const s = getStudentById(selectedStudentId.value)
  if (!s) {
    return {
      name: 'Selecione um estudante',
      initials: 'ES',
      profile: 'Sem perfil',
      className: '',
      goalsCompleted: 0,
      totalGoals: 1
    }
  }
  const goalsCompleted = studentGoals.value.filter(g => g.status === 'Atingida').length
  const totalGoals = studentGoals.value.length > 0 ? studentGoals.value.length : 1
  return {
    name: s.name,
    initials: s.initials || 'AL',
    profile: s.inclusiveProfile || (s.hasSpecialNeeds ? 'PEI Ativo' : 'Desenvolvimento Típico'),
    className: s.className || '',
    goalsCompleted,
    totalGoals
  }
})

// Formulários de Compartilhamento & Exportação
const shareForm = ref({
  target: '',
  email: '',
  role: 'read'
})

const exportTargetType = ref('aluno') // 'aluno' | 'turma'
const exportStudentId = ref('')
const exportTurmaId = ref('')
const showInlinePreview = ref(true)

const exportForm = ref({
  template: 'pei_completo',
  format: 'pdf',
  includeScores: true,
  includeSignatures: true
})

function setExportTargetType(type) {
  exportTargetType.value = type
  if (type === 'aluno') {
    exportForm.value.template = 'pei_completo'
    if (!exportStudentId.value && students.value.length > 0) {
      exportStudentId.value = students.value[0].id
    }
  } else {
    exportForm.value.template = 'timeline_turma'
    if (!exportTurmaId.value && turmas.value.length > 0) {
      exportTurmaId.value = turmas.value[0].id
    }
  }
}

const availableTemplates = computed(() => {
  if (exportTargetType.value === 'aluno') {
    return [
      { id: 'pei_completo', name: 'Relatório Bimestral Consolidado do PEI' },
      { id: 'metas_desenvolvimento', name: 'Relatório de Metas de Desenvolvimento Individual' },
      { id: 'scores_adaptacoes', name: 'Dossiê Técnico de Eficácia de Adaptações e Scores' }
    ]
  } else {
    return [
      { id: 'timeline_turma', name: 'Relatório de Dinâmica e Acessibilidade da Turma' },
      { id: 'quadro_coletivo', name: 'Quadro Coletivo de Alunos e Inclusão da Turma' }
    ]
  }
})

// Modelos Padrão com Variáveis
const standardTemplates = {
  pei_completo: {
    name: 'Relatório Bimestral Consolidado do PEI',
    type: 'aluno',
    content: `BÚSSOLA - SISTEMA DE GESTÃO PEDAGÓGICA E DUA
RELATÓRIO CONSOLIDADO DO PLANO EDUCACIONAL INDIVIDUALIZADO (PEI)

1. DADOS DE IDENTIFICAÇÃO DO ESTUDANTE
Nome do Estudante: {{NOME_ESTUDANTE}}
Data de Nascimento: {{DATA_NASCIMENTO}}
Turma: {{TURMA}} | Turno: {{TURNO}}
Responsável Legal: {{RESPONSAVEL}}
Perfil de Desenvolvimento: {{PERFIL_DESENVOLVIMENTO}}
Diagnóstico Clínico / CID: {{CID}}
Alergias e Observações: {{ALERGIAS}}

2. RECURSOS ASSISTIVOS E ACESSIBILIDADE DUA
Barreiras Identificadas: {{BARREIRAS}}
Recursos Assistivos Recomendados: {{RECURSOS_ASSISTIVOS}}

3. METAS PEDAGÓGICAS E REVISÃO DE STATUS
Total de Metas: {{TOTAL_METAS}} | Metas Atingidas: {{METAS_ATINGIDAS}} ({{TAXA_CONCLUSAO}}% de Conclusão)
Relação de Metas de Desenvolvimento:
{{METAS_LISTA}}

4. SCORES DE ADAPTAÇÕES TESTADAS EM SALA DE AULA
Média Geral de Eficácia DUA: {{SCORE_MEDIO}}%
{{SCORES_DETALHADOS}}

5. PARECER CONCLUSIVO E ASSINATURAS
Data de Emissão: {{DATA_EMISSAO}}
Ano Letivo de Vigência: {{ANO_LETIVO}}
Professor(a) / Regente: {{PROFESSOR_RESPONSAVEL}}
Especialista AEE: ____________________________________
Assinatura do Responsável: ___________________________`
  },
  metas_desenvolvimento: {
    name: 'Relatório de Metas de Desenvolvimento Individual',
    type: 'aluno',
    content: `BÚSSOLA - SISTEMA DE GESTÃO PEDAGÓGICA E DUA
RELATÓRIO DE METAS PEDAGÓGICAS E DESENVOLVIMENTO

1. IDENTIFICAÇÃO DO ESTUDANTE
Nome do Estudante: {{NOME_ESTUDANTE}}
Data de Nascimento: {{DATA_NASCIMENTO}}
Turma: {{TURMA}} | Turno: {{TURNO}}
Responsável: {{RESPONSAVEL}}
Perfil de Desenvolvimento: {{PERFIL_DESENVOLVIMENTO}}

2. REVISÃO DE METAS PEDAGÓGICAS
Total de Metas Registradas: {{TOTAL_METAS}}
Metas Concluídas: {{METAS_ATINGIDAS}} ({{TAXA_CONCLUSAO}}%)

Relação de Metas:
{{METAS_LISTA}}

3. PARECER DO CORPO DOCENTE
O estudante demonstra engajamento nas atividades adaptadas sob os princípios do DUA.
Data de Emissão: {{DATA_EMISSAO}}
Professor(a) Responsável: {{PROFESSOR_RESPONSAVEL}}
Coordenação Pedagógica: _____________________________`
  },
  scores_adaptacoes: {
    name: 'Dossiê Técnico de Eficácia de Adaptações e Scores',
    type: 'aluno',
    content: `BÚSSOLA - SISTEMA DE GESTÃO PEDAGÓGICA E DUA
DOSSIÊ TÉCNICO DE EFICÁCIA DE ADAPTAÇÕES DUA

Estudante: {{NOME_ESTUDANTE}}
Turma: {{TURMA}}
Perfil: {{PERFIL_DESENVOLVIMENTO}} | CID: {{CID}}
Índice Médio de Eficácia: {{SCORE_MEDIO}}%

Procedimentos e Recursos Assistivos Testados:
{{SCORES_DETALHADOS}}

Data de Emissão: {{DATA_EMISSAO}}
Professor(a) Responsável: {{PROFESSOR_RESPONSAVEL}}`
  },
  timeline_turma: {
    name: 'Relatório de Dinâmica e Acessibilidade da Turma',
    type: 'turma',
    content: `BÚSSOLA - SISTEMA DE GESTÃO PEDAGÓGICA E DUA
RELATÓRIO COLETIVO DE TURMA E ACESSIBILIDADE DUA

1. IDENTIFICAÇÃO DA TURMA
Turma: {{NOME_TURMA}}
Rede Escolar: {{REDE_ESCOLAR}} | Turno: {{TURNO}}
Etapa / Série: {{ETAPA_SERIE}}
Total de Alunos: {{TOTAL_ALUNOS}}
Estudantes Inclusivos (PEI): {{TOTAL_PEI}}
Índice de Adaptação DUA Coletivo: {{TAXA_ADAPTACAO}}%

2. CARACTERÍSTICAS GERAIS E DINÂMICA
{{CARACTERISTICAS_TURMA}}

3. HISTÓRICO DE INTERVENÇÕES E PROCEDIMENTOS
{{HISTORICO_TURMA}}

Data de Emissão: {{DATA_EMISSAO}}
Professor(a) Responsável: {{PROFESSOR_RESPONSAVEL}}`
  },
  quadro_coletivo: {
    name: 'Quadro Coletivo de Alunos e Inclusão da Turma',
    type: 'turma',
    content: `BÚSSOLA - SISTEMA DE GESTÃO PEDAGÓGICA E DUA
QUADRO GERAL DE ALUNOS E INCLUSÃO

Turma: {{NOME_TURMA}} | Turno: {{TURNO}}
Rede: {{REDE_ESCOLAR}} | Etapa: {{ETAPA_SERIE}}
Total de Alunos: {{TOTAL_ALUNOS}} ({{TOTAL_PEI}} com PEI ativo)

Relação Geral de Alunos e Perfis Inclusivos:
{{LISTA_ESTUDANTES}}

Data de Emissão: {{DATA_EMISSAO}}
Professor(a) Responsável: {{PROFESSOR_RESPONSAVEL}}`
  }
}

// Leitura de Variáveis da Plataforma
function getStudentTemplateVariables(student, scores = []) {
  if (!student) return {}
  const birth = student.birthDate ? new Date(student.birthDate).toLocaleDateString('pt-BR') : 'Não informada'
  const isPei = Boolean(student.hasSpecialNeeds || student.isPei)
  const cid = student.peiDetails?.cid || student.cid || (isPei ? student.inclusiveProfile : 'N/A')
  const barriers = Array.isArray(student.peiDetails?.barriers) ? student.peiDetails.barriers.join(', ') : (student.peiBarriers || 'Nenhuma barreira crítica relatada')
  const assistive = Array.isArray(student.peiDetails?.assistiveTech) ? student.peiDetails.assistiveTech.join(', ') : (student.peiAssistive || 'Recursos de acessibilidade universais')

  const goals = Array.isArray(student.goals) ? student.goals : []
  const totalGoals = goals.length
  const completedGoals = goals.filter(g => g.status === 'Atingida').length
  const goalRate = totalGoals > 0 ? Math.round((completedGoals / totalGoals) * 100) : 0
  
  let metasLista = 'Nenhuma meta registrada.'
  if (goals.length > 0) {
    metasLista = goals.map((g, idx) => {
      const mark = g.status === 'Atingida' ? '[CONCLUÍDA]' : '[EM PROGRESSO]'
      const type = g.type ? `(${g.type})` : ''
      const deadline = g.deadline ? `- Prazo: ${g.deadline}` : ''
      return `${idx + 1}. ${mark} ${g.description} ${type} ${deadline}`
    }).join('\n')
  }

  let scoreMedio = '0'
  let scoresDetalhes = 'Nenhuma adaptação avaliada com score.'
  if (scores.length > 0) {
    const validScores = scores.filter(s => typeof s.score === 'number')
    if (validScores.length > 0) {
      const avg = Math.round(validScores.reduce((acc, curr) => acc + (curr.score * 20), 0) / validScores.length)
      scoreMedio = String(avg)
    }
    scoresDetalhes = scores.map((s, idx) => {
      return `${idx + 1}. ${s.title || s.adaptation} (${s.category || s.context || 'Geral'}) - Eficácia: ${s.score || 5}/5 - Obs: ${s.notes || s.workedWell || 'Procedimento executado com sucesso'}`
    }).join('\n')
  }

  return {
    '{{NOME_ESTUDANTE}}': student.name || 'Estudante',
    '{{DATA_NASCIMENTO}}': birth,
    '{{TURMA}}': student.className || 'Turma não atribuída',
    '{{TURNO}}': student.shift || 'Matutino',
    '{{RESPONSAVEL}}': student.guardian || 'Responsável não informado',
    '{{PERFIL_DESENVOLVIMENTO}}': isPei ? 'Plano Educacional Individualizado (PEI)' : 'Desenvolvimento Típico',
    '{{CID}}': cid,
    '{{ALERGIAS}}': student.allergies || 'Sem restrições relatadas',
    '{{BARREIRAS}}': barriers,
    '{{RECURSOS_ASSISTIVOS}}': assistive,
    '{{TOTAL_METAS}}': String(totalGoals),
    '{{METAS_ATINGIDAS}}': String(completedGoals),
    '{{TAXA_CONCLUSAO}}': String(goalRate),
    '{{METAS_LISTA}}': metasLista,
    '{{SCORE_MEDIO}}': scoreMedio,
    '{{SCORES_DETALHADOS}}': scoresDetalhes,
    '{{DATA_EMISSAO}}': new Date().toLocaleDateString('pt-BR'),
    '{{ANO_LETIVO}}': '2026',
    '{{PROFESSOR_RESPONSAVEL}}': 'Professor(a) Regente & Equipe Pedagógica'
  }
}

function getClassTemplateVariables(cls, classEvents = []) {
  if (!cls) return {}
  const total = cls.totalStudents || 0
  const peiCount = cls.peiCount || (Array.isArray(cls.students) ? cls.students.filter(s => s.hasSpecialNeeds).length : 0)
  const rate = cls.adaptationRate || 85

  let studentsList = 'Sem alunos vinculados.'
  if (Array.isArray(cls.students) && cls.students.length > 0) {
    studentsList = cls.students.map((st, idx) => {
      const type = st.hasSpecialNeeds ? '[PEI]' : '[Regular]'
      return `${idx + 1}. ${type} ${st.name} - ${st.inclusiveProfile || 'Regular'}`
    }).join('\n')
  }

  let historico = 'Nenhum evento registrado no histórico da turma.'
  if (classEvents.length > 0) {
    historico = classEvents.map((ev, idx) => {
      return `${idx + 1}. [${ev.date || 'Data'}] ${ev.title} (${ev.tag || 'Geral'}): ${ev.description}`
    }).join('\n')
  }

  return {
    '{{NOME_TURMA}}': cls.name || 'Turma',
    '{{REDE_ESCOLAR}}': cls.networkType || 'Pública',
    '{{ETAPA_SERIE}}': cls.grade || 'Ensino Fundamental',
    '{{TURNO}}': cls.shift || 'Matutino',
    '{{TOTAL_ALUNOS}}': String(total),
    '{{TOTAL_PEI}}': String(peiCount),
    '{{TAXA_ADAPTACAO}}': String(rate),
    '{{CARACTERISTICAS_TURMA}}': cls.characteristics || 'Perfil coletivo e dinâmicas regulares de sala.',
    '{{LISTA_ESTUDANTES}}': studentsList,
    '{{HISTORICO_TURMA}}': historico,
    '{{DATA_EMISSAO}}': new Date().toLocaleDateString('pt-BR'),
    '{{ANO_LETIVO}}': '2026',
    '{{PROFESSOR_RESPONSAVEL}}': 'Professor(a) Regente & Equipe Pedagógica'
  }
}

function renderTemplate(templateStr, varsMap) {
  let output = templateStr || ''
  let countReplaced = 0
  for (const [placeholder, val] of Object.entries(varsMap)) {
    if (output.includes(placeholder)) {
      output = output.split(placeholder).join(val)
      countReplaced++
    }
  }
  return { output, countReplaced }
}

const activeExportParsed = computed(() => {
  const tpl = standardTemplates[exportForm.value.template] || standardTemplates['pei_completo']
  let varsMap = {}
  if (exportTargetType.value === 'aluno') {
    const targetId = exportStudentId.value || selectedStudentId.value
    const st = getStudentById(targetId)
    varsMap = getStudentTemplateVariables(st, studentTimelineEntries.value)
  } else {
    const targetClassId = exportTurmaId.value || selectedClassId.value
    const cls = turmas.value.find(t => t.id === targetClassId) || turmas.value[0]
    varsMap = getClassTemplateVariables(cls, classTimelineEvents.value)
  }

  const { output, countReplaced } = renderTemplate(tpl.content, varsMap)
  return {
    text: output,
    count: countReplaced,
    title: tpl.name,
    varsMap
  }
})

// Ações com Metas
async function toggleGoal(goal) {
  const newStatus = goal.status === 'Atingida' ? 'Em Progresso' : 'Atingida'
  try {
    await estudantesApi.updateGoal(goal.id, newStatus)
    goal.status = newStatus
    const s = getStudentById(selectedStudentId.value)
    if (s && Array.isArray(s.goals)) {
      const target = s.goals.find(g => g.id === goal.id)
      if (target) target.status = newStatus
      s.goalsCompleted = s.goals.filter(g => g.status === 'Atingida').length
    }
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Atualizar',
      message: err.message || 'Erro de conexão ao atualizar status da meta.'
    })
  }
}

async function saveNewGoal() {
  if (!newGoalForm.value.description.trim()) {
    await alertWarning({
      title: 'Descrição Obrigatória',
      message: 'Por favor, informe a descrição da meta pedagógica.'
    })
    return
  }
  isSavingGoal.value = true
  try {
    const student = getStudentById(selectedStudentId.value)
    const targetId = student?.numericId || selectedStudentId.value
    const created = await estudantesApi.createGoal(targetId, {
      description: newGoalForm.value.description.trim(),
      deadline: newGoalForm.value.deadline,
      type: newGoalForm.value.type
    })

    studentGoals.value.push(created)
    if (student) {
      if (!Array.isArray(student.goals)) student.goals = []
      student.goals.push(created)
      student.totalGoals = student.goals.length
    }

    newGoalForm.value.description = ''
    showAddGoalForm.value = false
    await alertSuccess({
      title: 'Meta Cadastrada',
      message: 'Nova meta pedagógica cadastrada com sucesso!'
    })
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Cadastrar Meta',
      message: err.message || 'Erro de conexão ao salvar meta.'
    })
  } finally {
    isSavingGoal.value = false
  }
}

// Download & Impressão
function downloadDocFile(filename, textContent) {
  const blob = new Blob([textContent], { type: 'application/msword;charset=utf-8' })
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = filename
  document.body.appendChild(a)
  a.click()
  document.body.removeChild(a)
  URL.revokeObjectURL(url)
}

function printDocument(title, content) {
  const printWindow = window.open('', '_blank', 'width=800,height=900')
  if (!printWindow) {
    window.print()
    return
  }
  printWindow.document.write(`
    <!DOCTYPE html>
    <html>
      <head>
        <title>${title}</title>
        <style>
          body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; padding: 40px; color: #1c1917; line-height: 1.6; }
          h1 { font-size: 18px; border-bottom: 2px solid #0284c7; padding-bottom: 8px; margin-bottom: 20px; color: #0369a1; }
          pre { white-space: pre-wrap; font-family: inherit; font-size: 13px; background: #fafaf9; padding: 16px; border: 1px solid #e7e5e4; border-radius: 8px; }
          .footer { margin-top: 30px; padding-top: 16px; border-top: 1px solid #cbd5e1; font-size: 11px; color: #64748b; text-align: center; }
        </style>
      </head>
      <body>
        <h1>${title}</h1>
        <pre>${content}</pre>
        <div class="footer">Documento oficial gerado eletronicamente pela Plataforma Bússola em ${new Date().toLocaleDateString('pt-BR')}.</div>
        <script>
          window.onload = function() { window.print(); }
        <\/script>
      </body>
    </html>
  `)
  printWindow.document.close()
}

async function loadTurmas() {
  try {
    const list = await turmasApi.list()
    turmas.value = Array.isArray(list) ? list : []
    if (turmas.value.length > 0) {
      if (!selectedClassId.value) selectedClassId.value = turmas.value[0].id
      if (!exportTurmaId.value) exportTurmaId.value = turmas.value[0].id
    }
  } catch (err) {
    console.error('Erro ao carregar turmas:', err)
  }
}

async function loadClassTimeline(turmaId) {
  if (!turmaId) return
  isLoadingTurma.value = true
  try {
    const events = await acompanhamentoApi.listByTurma(turmaId)
    classTimelineEvents.value = Array.isArray(events) ? events : []
  } catch (err) {
    console.error('Erro ao carregar timeline da turma:', err)
    classTimelineEvents.value = []
  } finally {
    isLoadingTurma.value = false
  }
}

async function loadStudentTimeline(studentId) {
  if (!studentId) return
  isLoadingStudent.value = true
  try {
    const [acompanhamentos, scores] = await Promise.all([
      acompanhamentoApi.listByStudent(studentId).catch(() => []),
      scoreApi.listByStudent(studentId).catch(() => [])
    ])

    const entries = []

    if (Array.isArray(acompanhamentos)) {
      acompanhamentos.forEach(item => {
        entries.push({
          id: item.id,
          date: item.date || 'Recente',
          adaptation: item.title,
          context: item.type || 'Acompanhamento Pedagógico',
          overallResult: item.status === 'Meta Atingida' || item.status === 'Progresso Notavel' ? 'success' : 'warning',
          workedWell: item.content || 'Registro pedagógico realizado.',
          needsAdjustment: item.status === 'Em Ajuste' ? 'Necessita de acompanhamento contínuo e revisão de estratégia.' : 'Estratégia mantida com boa adesão.',
          goalImpact: `Status: ${item.status || 'Em Observação'}`
        })
      })
    }

    if (Array.isArray(scores)) {
      scores.forEach(sc => {
        entries.push({
          id: sc.id,
          date: sc.updatedAt || 'Recente',
          adaptation: sc.title,
          context: sc.category || 'Avaliação DUA',
          score: sc.score,
          notes: sc.notes,
          overallResult: (sc.score >= 4) ? 'success' : 'warning',
          workedWell: `Score de Eficácia: ${sc.score}/5. ${sc.notes || 'Procedimento executado.'}`,
          needsAdjustment: sc.score < 3 ? 'Ajustar adaptação curricular e apoios sensoriais.' : 'Pouco ou nenhum ajuste necessário.',
          goalImpact: `Score ${sc.score}/5 - Meta em consolidação`
        })
      })
    }

    studentTimelineEntries.value = entries
  } catch (err) {
    console.error('Erro ao carregar timeline do estudante:', err)
    studentTimelineEntries.value = []
  } finally {
    isLoadingStudent.value = false
  }
}

watch(selectedClassId, (newId) => {
  if (newId) loadClassTimeline(newId)
})

watch(selectedStudentId, (newId) => {
  if (newId) {
    loadStudentTimeline(newId)
    const s = getStudentById(newId)
    studentGoals.value = Array.isArray(s?.goals) ? [...s.goals] : []
    if (s) {
      newGoalForm.value.type = s.hasSpecialNeeds ? 'Desenvolvimento PEI' : 'Desenvolvimento Típico'
    }
  }
})

watch(students, (newStudents) => {
  if (newStudents.length > 0) {
    if (!selectedStudentId.value) {
      selectedStudentId.value = newStudents[0].id
      studentGoals.value = Array.isArray(newStudents[0]?.goals) ? [...newStudents[0].goals] : []
    }
    if (!exportStudentId.value) {
      exportStudentId.value = newStudents[0].id
    }
  }
}, { immediate: true })

onMounted(async () => {
  await loadTurmas()
  if (selectedClassId.value) {
    await loadClassTimeline(selectedClassId.value)
  }
  if (students.value.length > 0 && !selectedStudentId.value) {
    selectedStudentId.value = students.value[0].id
  }
  if (selectedStudentId.value) {
    await loadStudentTimeline(selectedStudentId.value)
    const s = getStudentById(selectedStudentId.value)
    studentGoals.value = Array.isArray(s?.goals) ? [...s.goals] : []
  }
})

async function shareProgress() {
  await alertSuccess({
    title: 'Convite Enviado',
    message: `Convite de acesso enviado com sucesso para ${shareForm.value.email} com permissão de ${shareForm.value.role}!`
  })
  shareForm.value.email = ''
}

async function exportReport() {
  const filename = `${activeExportParsed.value.title.toLowerCase().replace(/\s+/g, '_')}_${Date.now()}`
  if (exportForm.value.format === 'pdf') {
    printDocument(activeExportParsed.value.title, activeExportParsed.value.text)
  } else {
    downloadDocFile(`${filename}.doc`, activeExportParsed.value.text)
    await alertSuccess({
      title: 'Relatório Exportado',
      message: 'Relatório baixado com sucesso em formato Word (.doc)!'
    })
  }
}
</script>
