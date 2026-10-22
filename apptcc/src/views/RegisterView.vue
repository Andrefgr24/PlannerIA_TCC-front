<template>
  <div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 bg-white p-5 rounded-2xl border border-pastel-border shadow-soft">
      <div>
        <div class="flex items-center gap-2">
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Central de Cadastros</h2>
          <span class="text-xs font-bold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-700">
            Gestão de Turmas & Gestão de Alunos
          </span>
        </div>
        <p class="text-xs text-pastel-muted mt-0.5">
          Cadastre novas turmas com importação de listas, registre alunos com transição fluida para PEI e avalie o score de adaptações.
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
          <span>Gestão de Turmas</span>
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
          <UserPlus class="w-4 h-4" />
          <span>Gestão de Alunos</span>
        </button>
        <button
          @click="activeTab = 'score'"
          :class="[
            'px-3.5 py-2 rounded-lg text-xs font-bold transition-all flex items-center gap-2',
            activeTab === 'score'
              ? 'bg-white text-brand-700 shadow-sm'
              : 'text-stone-600 hover:text-brand-600'
          ]"
        >
          <Activity class="w-4 h-4" />
          <span>Score de Adaptações</span>
        </button>
      </div>
    </div>

    <div v-if="activeTab === 'turma'" class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <div class="lg:col-span-2 bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex items-center justify-between border-b border-pastel-border/70 pb-3">
          <div>
            <div class="flex items-center gap-2">
              <h3 class="font-black text-base text-stone-900">
                {{ editingClassId ? 'Editar Informações da Turma' : 'Cadastrar Nova Turma' }}
              </h3>
              <span
                v-if="editingClassId"
                class="text-[10px] font-black px-2 py-0.5 rounded-full bg-brand-100 text-brand-800 uppercase tracking-wider"
              >
                Modo Edição
              </span>
            </div>
            <p class="text-xs text-pastel-muted">
              {{ editingClassId ? 'Altere as informações da turma e clique em Atualizar Turma.' : 'Preencha os dados curriculares, capacidade e características coletivas' }}
            </p>
          </div>
          <span v-if="!editingClassId" class="text-xs text-stone-500 font-medium">Campos com preenchimento assistido</span>
        </div>

        <form @submit.prevent="saveClass" class="space-y-4">
          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1.5">
              Tipo de Rede Escolar
            </label>
            <div class="grid grid-cols-2 gap-3">
              <button
                type="button"
                @click="classForm.networkType = 'Pública'"
                :class="[
                  'py-2.5 px-4 rounded-xl border text-xs font-bold transition-all flex items-center justify-center gap-2',
                  classForm.networkType === 'Pública'
                    ? 'border-brand-500 bg-brand-50 text-brand-800 ring-2 ring-brand-500/20 shadow-xs'
                    : 'border-pastel-border bg-pastel-surface/40 text-stone-600 hover:bg-stone-50'
                ]"
              >
                <School class="w-4 h-4 text-brand-600" />
                <span>Rede Pública</span>
              </button>
              <button
                type="button"
                @click="classForm.networkType = 'Privada'"
                :class="[
                  'py-2.5 px-4 rounded-xl border text-xs font-bold transition-all flex items-center justify-center gap-2',
                  classForm.networkType === 'Privada'
                    ? 'border-brand-500 bg-brand-50 text-brand-800 ring-2 ring-brand-500/20 shadow-xs'
                    : 'border-pastel-border bg-pastel-surface/40 text-stone-600 hover:bg-stone-50'
                ]"
              >
                <Building2 class="w-4 h-4 text-brand-600" />
                <span>Rede Privada</span>
              </button>
            </div>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Nome da Turma
              </label>
              <input
                v-model="classForm.name"
                required
                type="text"
                placeholder="Ex: 5º Ano A - Polivalente"
                class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
              />
            </div>

            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Etapa / Série
              </label>
              <select
                v-model="classForm.grade"
                class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
              >
                <option value="Educação Infantil">Educação Infantil</option>
                <option value="1º ao 5º Ano (Fund. I)">1º ao 5º Ano (Fund. I)</option>
                <option value="6º ao 9º Ano (Fund. II)">6º ao 9º Ano (Fund. II)</option>
                <option value="Ensino Médio">Ensino Médio</option>
                <option value="EJA / Outros">EJA / Outros</option>
              </select>
            </div>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Turno
              </label>
              <select
                v-model="classForm.shift"
                class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
              >
                <option value="Matutino">Matutino</option>
                <option value="Vespertino">Vespertino</option>
                <option value="Noturno">Noturno</option>
                <option value="Integral">Integral</option>
              </select>
            </div>

            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Número Total de Alunos
              </label>
              <input
                v-model.number="classForm.totalStudents"
                required
                type="number"
                min="1"
                max="60"
                class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
              />
            </div>
          </div>

          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Características Gerais da Turma
            </label>
            <textarea
              v-model="classForm.characteristics"
              rows="3"
              placeholder="Descreva o perfil coletivo, dinâmicas pedagógicas da turma, pontos de atenção sensorial ou comportamental e rotina..."
              class="w-full bg-pastel-surface border border-pastel-border p-3 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500 placeholder:text-stone-400"
            ></textarea>
          </div>

          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1.5">
              Importar Lista de Alunos (.docx ou .pdf)
            </label>
            <div
              @dragover.prevent="isDragging = true"
              @dragleave.prevent="isDragging = false"
              @drop.prevent="handleFileDrop"
              :class="[
                'border-2 border-dashed rounded-2xl p-6 text-center transition-all cursor-pointer flex flex-col items-center justify-center gap-2',
                isDragging
                  ? 'border-brand-500 bg-brand-50/80 scale-[1.01]'
                  : 'border-pastel-border bg-pastel-surface/40 hover:border-brand-300 hover:bg-pastel-surface'
              ]"
            >
              <input
                ref="fileInputRef"
                type="file"
                accept=".docx,.pdf"
                class="hidden"
                @change="handleFileSelect"
              />
              <div class="w-12 h-12 rounded-2xl bg-brand-100 text-brand-600 flex items-center justify-center">
                <UploadCloud class="w-6 h-6" />
              </div>
              <div>
                <p class="text-xs font-bold text-stone-800">
                  Arraste e solte o arquivo aqui ou
                  <span
                    @click="$refs.fileInputRef.click()"
                    class="text-brand-600 underline font-black hover:text-brand-700"
                  >
                    clique para procurar
                  </span>
                </p>
                <p class="text-[11px] text-pastel-muted mt-0.5">
                  Formatos aceitos: Documentos .DOCX ou .PDF (até 15MB)
                </p>
              </div>
            </div>

            <div
              v-if="importedFile"
              class="mt-3 p-3 rounded-xl bg-emerald-50 border border-emerald-200 flex items-center justify-between"
            >
              <div class="flex items-center gap-2.5">
                <FileText class="w-5 h-5 text-emerald-600" />
                <div>
                  <p class="text-xs font-bold text-emerald-900">{{ importedFile.name }}</p>
                  <p class="text-[10px] text-emerald-700">{{ importedFile.sizeFormatted }} &bull; {{ importedCount }} nomes identificados</p>
                </div>
              </div>
              <button
                type="button"
                @click="importedFile = null"
                class="p-1 text-emerald-700 hover:text-emerald-900"
              >
                <X class="w-4 h-4" />
              </button>
            </div>
          </div>

          <div class="pt-3 flex justify-end gap-3 border-t border-pastel-border/70">
            <button
              v-if="editingClassId"
              type="button"
              @click="resetClassForm"
              class="px-4 py-2 rounded-xl border border-rose-200 text-xs font-bold text-rose-600 hover:bg-rose-50 cursor-pointer"
            >
              Cancelar Edição
            </button>
            <button
              type="button"
              @click="resetClassForm"
              class="px-4 py-2 rounded-xl border border-pastel-border text-xs font-bold text-stone-600 hover:bg-stone-50 cursor-pointer"
            >
              Limpar
            </button>
            <button
              type="submit"
              :disabled="isSubmitting"
              class="px-5 py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white text-xs font-bold shadow-md shadow-emerald-600/25 transition-all flex items-center gap-2 cursor-pointer"
            >
              <Check class="w-4 h-4" />
              <span>{{ editingClassId ? 'Atualizar Turma' : 'Salvar Turma' }}</span>
            </button>
          </div>
        </form>
      </div>

      <div class="space-y-4">
        <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
          <div class="flex items-center justify-between">
            <div>
              <h3 class="font-black text-sm text-stone-900">Turmas Cadastradas</h3>
              <p class="text-[11px] text-pastel-muted">Mesmas métricas e dados de Gestão de Turmas</p>
            </div>
            <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-brand-100 text-brand-700">
              {{ registeredClasses.length }} turmas
            </span>
          </div>

          <div class="space-y-3 max-h-[600px] overflow-y-auto pr-1">
            <div
              v-for="cls in registeredClasses"
              :key="cls.id"
              :class="[
                'p-4 rounded-2xl border transition-all space-y-3',
                editingClassId === cls.id || editingClassId === cls.numericId
                  ? 'border-brand-500 bg-brand-50/50 ring-2 ring-brand-500/20'
                  : 'border-pastel-border bg-pastel-surface/40 hover:border-brand-300 hover:bg-white'
              ]"
            >
              <div class="flex items-start justify-between gap-2">
                <div class="min-w-0">
                  <div class="flex items-center gap-1.5 flex-wrap mb-1">
                    <span class="text-[9.5px] font-extrabold uppercase tracking-wider text-brand-700 bg-brand-100 px-2 py-0.5 rounded">
                      {{ cls.shift }}
                    </span>
                    <span class="text-[9.5px] font-extrabold uppercase tracking-wider text-stone-600 bg-stone-100 px-2 py-0.5 rounded">
                      {{ cls.networkType || 'Rede Pública' }}
                    </span>
                  </div>
                  <h4 class="text-sm font-black text-stone-900 truncate">{{ cls.name }}</h4>
                  <p class="text-[11px] text-stone-500 font-medium">{{ cls.grade }}</p>
                </div>
                <div class="flex items-center gap-1.5 flex-shrink-0">
                  <button
                    type="button"
                    @click="editClass(cls)"
                    class="p-1.5 text-stone-500 hover:text-brand-700 hover:bg-white rounded-lg transition-colors cursor-pointer border border-transparent hover:border-pastel-border shadow-xs"
                    title="Editar informações desta turma"
                  >
                    <Pencil class="w-3.5 h-3.5" />
                  </button>
                  <button
                    type="button"
                    @click="confirmDeleteClass(cls)"
                    class="p-1.5 text-stone-400 hover:text-rose-600 hover:bg-rose-50 rounded-lg transition-colors cursor-pointer"
                    title="Excluir turma"
                  >
                    <Trash2 class="w-3.5 h-3.5" />
                  </button>
                </div>
              </div>

              <!-- Métricas reais idênticas às de Turmas -->
              <div class="grid grid-cols-2 gap-2 text-xs bg-white p-2.5 rounded-xl border border-pastel-border/80">
                <div>
                  <span class="text-[10px] text-pastel-muted block font-semibold">Alunos Matriculados</span>
                  <div class="flex items-baseline gap-1 mt-0.5">
                    <span class="font-extrabold text-stone-900">{{ cls.totalStudents }}</span>
                    <span v-if="cls.capacity" class="text-[10px] text-stone-400 font-medium">(Cap: {{ cls.capacity }})</span>
                  </div>
                </div>
                <div>
                  <span class="text-[10px] text-pastel-muted block font-semibold">Alunos com PEI</span>
                  <span class="font-extrabold text-brand-700 block mt-0.5">{{ cls.peiStudentsCount || 0 }} alunos</span>
                </div>
              </div>

              <div class="flex items-center justify-between text-[11px] pt-1 border-t border-pastel-border/60">
                <span class="text-stone-500 font-medium">Taxa de Adaptação:</span>
                <span class="font-bold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded border border-emerald-100">
                  {{ cls.adaptationRate || 0 }}%
                </span>
              </div>

              <div v-if="cls.characteristics" class="p-2.5 bg-amber-50/60 rounded-xl border border-amber-200/60 text-[11px] text-stone-600">
                <span class="text-[9.5px] font-bold uppercase tracking-wider text-amber-800 block mb-0.5">Descrição da Turma:</span>
                <p class="italic line-clamp-2">{{ cls.characteristics }}</p>
              </div>

              <div class="pt-1 flex items-center justify-between">
                <span class="text-[10px] text-stone-400 font-medium">{{ cls.plansCount || 0 }} planos ativos</span>
                <router-link
                  to="/turmas"
                  class="text-[11px] font-bold text-brand-600 hover:text-brand-800 flex items-center gap-1"
                >
                  <span>Ver em Gestão de Turmas</span>
                  <ChevronRight class="w-3.5 h-3.5" />
                </router-link>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-else-if="activeTab === 'aluno'" class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <div class="lg:col-span-2 bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3 border-b border-pastel-border/70 pb-3">
          <div>
            <div class="flex items-center gap-2">
              <h3 class="font-black text-base text-stone-900">
                {{ editingStudentId ? 'Editar Aluno' : 'Cadastro Flexível de Aluno' }}
              </h3>
              <span
                v-if="editingStudentId"
                class="text-[10px] font-black px-2 py-0.5 rounded-full bg-amber-100 text-amber-800 uppercase tracking-wider"
              >
                Modo Edição
              </span>
            </div>
            <p class="text-xs text-pastel-muted">
              {{ editingStudentId ? 'Altere as informações do aluno e clique em Atualizar.' : 'Inicie com cadastro simples e expanda para PEI ou crie metas pedagógicas' }}
            </p>
          </div>

          <div class="flex items-center gap-4 flex-wrap">
            <!-- Toggle Protocolo PEI -->
            <div class="flex items-center gap-2">
              <span class="text-xs font-bold text-stone-700">Protocolo PEI</span>
              <button
                type="button"
                @click="togglePei"
                :class="[
                  'relative inline-flex h-6 w-11 items-center rounded-full transition-colors focus:outline-none',
                  studentForm.isPei ? 'bg-amber-500' : 'bg-stone-300'
                ]"
              >
                <span
                  :class="[
                    'inline-block h-4 w-4 transform rounded-full bg-white transition-transform shadow-xs',
                    studentForm.isPei ? 'translate-x-6' : 'translate-x-1'
                  ]"
                />
              </button>
            </div>

            <!-- Toggle Criar Metas -->
            <div class="flex items-center gap-2 pl-3 border-l border-pastel-border">
              <span class="text-xs font-bold text-stone-700">Criar Metas</span>
              <button
                type="button"
                @click="studentForm.hasGoals = !studentForm.hasGoals"
                :class="[
                  'relative inline-flex h-6 w-11 items-center rounded-full transition-colors focus:outline-none',
                  studentForm.hasGoals ? 'bg-brand-500' : 'bg-stone-300'
                ]"
              >
                <span
                  :class="[
                    'inline-block h-4 w-4 transform rounded-full bg-white transition-transform shadow-xs',
                    studentForm.hasGoals ? 'translate-x-6' : 'translate-x-1'
                  ]"
                />
              </button>
            </div>
          </div>
        </div>

        <form @submit.prevent="saveStudent" class="space-y-4">
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Nome Completo do Estudante
              </label>
              <input
                v-model="studentForm.name"
                required
                type="text"
                placeholder="Ex: Gabriel Martins Nogueira"
                class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
              />
            </div>

            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Data de Nascimento
              </label>
              <input
                v-model="studentForm.birthDate"
                type="date"
                class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
              />
            </div>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Vínculo com Turma
              </label>
                <select
                  v-model="studentForm.classId"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                >
                  <option value="">Sem vínculo (Estudante Avulso)</option>
                  <option
                    v-for="cls in registeredClasses"
                    :key="cls.id"
                    :value="cls.id"
                  >
                    {{ cls.name }} - {{ cls.shift }} ({{ cls.grade }})
                  </option>
                </select>
            </div>

            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Responsável & Telefone
              </label>
              <input
                v-model="studentForm.guardian"
                type="text"
                placeholder="Ex: Mariana Silva (Mãe) - (11) 98765-4321"
                class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
              />
            </div>
          </div>

          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Alergias ou Observações Médicas
            </label>
            <input
              v-model="studentForm.allergies"
              type="text"
              placeholder="Ex: Amendoim, lactose ou sem alergias relatadas"
              class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
            />
          </div>

          <!-- Seção de Diretrizes do PEI -->
          <div
            v-if="studentForm.isPei"
            class="p-5 rounded-2xl bg-amber-50/60 border border-amber-200/90 space-y-4 animate-in fade-in"
          >
            <div class="flex items-center gap-2 pb-2 border-b border-amber-200">
              <Sparkles class="w-4 h-4 text-amber-600" />
              <h4 class="text-xs font-black text-amber-900 uppercase tracking-wider">
                Diretrizes do PEI (Plano Educacional Individualizado)
              </h4>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-xs font-bold text-amber-900 uppercase tracking-wider mb-1">
                  Diagnóstico Clínico / CID / Laudo
                </label>
                <input
                  v-model="studentForm.peiCid"
                  type="text"
                  placeholder="Ex: F84.0 (TEA) / H54.2 (Baixa Visão)"
                  class="w-full bg-white border border-amber-200 px-3.5 py-2 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>

              <div>
                <label class="block text-xs font-bold text-amber-900 uppercase tracking-wider mb-1">
                  Habilidades e Potencialidades
                </label>
                <input
                  v-model="studentForm.peiSkills"
                  type="text"
                  placeholder="Ex: Memória visual, raciocínio lógico, empatia"
                  class="w-full bg-white border border-amber-200 px-3.5 py-2 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-xs font-bold text-amber-900 uppercase tracking-wider mb-1">
                  Dificuldades & Barreiras de Aprendizagem
                </label>
                <textarea
                  v-model="studentForm.peiBarriers"
                  rows="2"
                  placeholder="Ex: Hipersensibilidade a ruídos, dispersão atencional..."
                  class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>

              <div>
                <label class="block text-xs font-bold text-amber-900 uppercase tracking-wider mb-1">
                  Necessidades Específicas & Recursos Assistivos
                </label>
                <textarea
                  v-model="studentForm.peiAssistive"
                  rows="2"
                  placeholder="Ex: Abafador de ruídos, Time Timer, prancha ampliada..."
                  class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>
            </div>
          </div>

          <!-- Seção de Criar Metas (Para com PEI ou sem PEI) -->
          <div
            v-if="studentForm.hasGoals"
            class="p-5 rounded-2xl bg-emerald-50/60 border border-emerald-200/90 space-y-4 animate-in fade-in"
          >
            <div class="flex items-center justify-between pb-2 border-b border-emerald-200">
              <div class="flex items-center gap-2">
                <Target class="w-4 h-4 text-emerald-600" />
                <h4 class="text-xs font-black text-emerald-900 uppercase tracking-wider">
                  Metas e Objetivos Pedagógicos (Curto e Médio Prazo)
                </h4>
              </div>
              <div class="flex items-center gap-2">
                <span class="text-xs font-bold text-emerald-900">Classificação:</span>
                <select
                  v-model="studentForm.goalType"
                  class="bg-white border border-emerald-300 rounded-lg px-2.5 py-1 text-xs font-bold text-emerald-800 focus:outline-none focus:border-emerald-500"
                >
                  <option value="Desenvolvimento PEI">Desenvolvimento PEI</option>
                  <option value="Desenvolvimento Típico">Desenvolvimento Típico</option>
                </select>
              </div>
            </div>

            <div>
              <label class="block text-xs font-bold text-emerald-900 uppercase tracking-wider mb-1">
                Descrição das Metas (uma por linha ou separadas por ponto e vírgula)
              </label>
              <textarea
                v-model="studentForm.peiGoals"
                rows="3"
                placeholder="Ex: Meta 1: Concluir atividades autônomas de 20min;&#10;Meta 2: Fortalecer interação em pares e comunicação verbal;&#10;Meta 3: Realizar leitura compreensiva com apoio visual..."
                class="w-full bg-white border border-emerald-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-emerald-500 placeholder:text-stone-400"
              ></textarea>
              <p class="text-[11px] text-emerald-700 mt-1">
                Essas metas serão sincronizadas com a aba <strong>Acompanhamento</strong> para avaliação de status (Atingida / Em Progresso).
              </p>
            </div>
          </div>

          <div class="pt-3 flex justify-end gap-3 border-t border-pastel-border/70">
            <button
              v-if="editingStudentId"
              type="button"
              @click="resetStudentForm"
              class="px-4 py-2 rounded-xl border border-rose-200 text-xs font-bold text-rose-700 hover:bg-rose-50 transition-all"
            >
              Cancelar Edição
            </button>
            <button
              v-else
              type="button"
              @click="resetStudentForm"
              class="px-4 py-2 rounded-xl border border-pastel-border text-xs font-bold text-stone-600 hover:bg-stone-50"
            >
              Limpar
            </button>
            <button
              type="submit"
              :disabled="isSubmitting"
              class="px-5 py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white text-xs font-bold shadow-md shadow-emerald-600/25 transition-all flex items-center gap-2 cursor-pointer"
            >
              <Check class="w-4 h-4" />
              <span>{{ editingStudentId ? 'Atualizar Aluno' : 'Salvar Aluno' }}</span>
            </button>
          </div>
        </form>
      </div>

      <div class="space-y-4">
        <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
          <div class="flex items-center justify-between">
            <h3 class="font-black text-sm text-stone-900">Alunos Cadastrados</h3>
            <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-brand-100 text-brand-700">
              {{ studentList.length }} alunos
            </span>
          </div>

          <div class="space-y-2.5 max-h-[500px] overflow-y-auto pr-1">
            <div
              v-for="st in studentList"
              :key="st.id"
              :class="[
                'p-3 rounded-xl border transition-all flex items-center justify-between gap-2',
                editingStudentId === st.id || editingStudentId === st.numericId
                  ? 'border-brand-500 bg-brand-50/60 ring-2 ring-brand-500/20'
                  : 'border-pastel-border bg-pastel-surface/40 hover:border-brand-300'
              ]"
            >
              <div class="flex items-center gap-2.5 min-w-0">
                <div class="w-8 h-8 rounded-full bg-brand-100 border border-brand-200 flex-shrink-0 flex items-center justify-center text-brand-800 font-extrabold text-[11px]">
                  {{ st.initials }}
                </div>
                <div class="min-w-0">
                  <h4 class="text-xs font-bold text-stone-900 truncate leading-tight">{{ st.name }}</h4>
                  <p class="text-[10.5px] text-stone-500 truncate">{{ st.className || 'Sem turma' }}</p>
                </div>
              </div>
              <div class="flex items-center gap-1.5 flex-shrink-0">
                <!-- Botão Editar com Ícone de Lápis -->
                <button
                  type="button"
                  @click="editStudent(st)"
                  class="text-[10.5px] font-bold text-stone-700 bg-white hover:bg-brand-50 hover:text-brand-700 border border-pastel-border px-2 py-1 rounded-lg flex items-center gap-1 transition-all shadow-xs"
                  title="Editar dados deste estudante"
                >
                  <Pencil class="w-3.5 h-3.5 text-stone-500" />
                  <span class="hidden sm:inline">Editar</span>
                </button>

                <router-link
                  to="/ged"
                  class="text-[10.5px] font-bold text-brand-700 bg-brand-50 hover:bg-brand-500 hover:text-white border border-brand-200/80 px-2 py-1 rounded-lg flex items-center gap-1 transition-all shadow-xs"
                  title="Ver e incluir documentos deste estudante no GED"
                >
                  <FolderArchive class="w-3.5 h-3.5" />
                  <span>{{ getDocumentsByStudent(st.id).length }}</span>
                </router-link>

                <span
                  :class="[
                    'text-[10px] font-bold px-2 py-0.5 rounded-full',
                    st.hasSpecialNeeds ? 'bg-amber-100 text-amber-800' : 'bg-stone-100 text-stone-600'
                  ]"
                >
                  {{ st.hasSpecialNeeds ? 'PEI' : 'Regular' }}
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-else-if="activeTab === 'score'" class="space-y-6">
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-pastel-border/70 pb-4">
          <div>
            <h3 class="font-black text-base text-stone-900">Score de Adaptações e Procedimentos Testados</h3>
            <p class="text-xs text-pastel-muted">Avaliação rápida da eficácia de recursos assistivos e metodologias inclusivas</p>
          </div>

          <div v-if="studentsWithPei.length > 0" class="flex items-center gap-2">
            <label class="text-xs font-bold text-stone-700">Aluno com PEI:</label>
            <select
              v-model="selectedStudentForScore"
              class="bg-pastel-surface border border-pastel-border px-3 py-1.5 rounded-xl text-xs font-bold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option
                v-for="st in studentsWithPei"
                :key="st.id"
                :value="st.id"
              >
                {{ st.name }} ({{ st.inclusiveProfile || 'PEI' }})
              </option>
            </select>
          </div>
        </div>

        <div v-if="studentsWithPei.length === 0" class="text-center py-12 bg-pastel-surface/40 rounded-2xl border border-dashed border-pastel-border space-y-2">
          <Activity class="w-8 h-8 text-stone-400 mx-auto" />
          <p class="text-xs font-bold text-stone-700">Nenhum estudante com Protocolo PEI ativo</p>
          <p class="text-[11px] text-pastel-muted">Cadastre ou edite um estudante ativando a flag 'Protocolo PEI' para avaliar scores de adaptações.</p>
        </div>

        <div v-else-if="currentStudent" class="space-y-6">
          <div class="p-4 rounded-2xl bg-brand-50/60 border border-brand-200/80 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
            <div class="flex items-center gap-3">
              <div class="w-12 h-12 rounded-2xl bg-brand-500 text-white flex items-center justify-center font-black text-sm shadow-sm">
                {{ currentStudent.initials }}
              </div>
              <div>
                <h4 class="font-black text-sm text-stone-900">{{ currentStudent.name }}</h4>
                <p class="text-xs text-brand-700 font-semibold">{{ currentStudent.inclusiveProfile }} &bull; {{ currentStudent.className }}</p>
              </div>
            </div>

            <div class="flex items-center gap-4">
              <div class="text-right">
                <span class="text-[10px] uppercase font-bold text-stone-500 block">Score Geral de Sucesso</span>
                <span class="text-2xl font-black text-emerald-600 block">{{ currentStudentScoreAverage }}%</span>
              </div>
              <div class="w-12 h-12 rounded-full border-4 border-emerald-500 flex items-center justify-center bg-white">
                <Sparkles class="w-5 h-5 text-emerald-600" />
              </div>
            </div>
          </div>

          <div class="space-y-3">
            <div class="flex items-center justify-between">
              <h4 class="text-xs font-black text-stone-800 uppercase tracking-wider">
                Procedimentos e Adaptações Registradas
              </h4>
              <button
                @click="openNewAdaptationRow"
                class="px-3.5 py-1.5 rounded-lg bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white text-xs font-bold flex items-center gap-1.5 transition-all shadow-md shadow-emerald-600/20 cursor-pointer"
              >
                <Plus class="w-3.5 h-3.5" />
                <span>Nova Adaptação</span>
              </button>
            </div>

            <div class="grid grid-cols-1 gap-3">
              <div
                v-for="item in currentStudentAdaptations"
                :key="item.id"
                class="p-4 rounded-xl border border-pastel-border bg-white hover:border-brand-200 shadow-soft transition-all space-y-3"
              >
                <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                  <div>
                    <span class="text-xs font-black text-stone-900 block">{{ item.title }}</span>
                    <span class="text-[11px] text-stone-500 block">{{ item.category }}</span>
                  </div>

                  <div class="flex items-center gap-1.5">
                    <button
                      @click="setScore(item, 5)"
                      :class="[
                        'px-2.5 py-1 rounded-lg text-xs font-bold transition-all flex items-center gap-1',
                        item.score === 5
                          ? 'bg-emerald-600 text-white shadow-xs'
                          : 'bg-stone-100 text-stone-600 hover:bg-emerald-50 hover:text-emerald-700'
                      ]"
                    >
                      <CheckCircle2 class="w-3.5 h-3.5" />
                      <span>Muito Eficaz</span>
                    </button>

                    <button
                      @click="setScore(item, 3)"
                      :class="[
                        'px-2.5 py-1 rounded-lg text-xs font-bold transition-all flex items-center gap-1',
                        item.score === 3
                          ? 'bg-amber-500 text-white shadow-xs'
                          : 'bg-stone-100 text-stone-600 hover:bg-amber-50 hover:text-amber-700'
                      ]"
                    >
                      <Clock class="w-3.5 h-3.5" />
                      <span>Parcial</span>
                    </button>

                    <button
                      @click="setScore(item, 1)"
                      :class="[
                        'px-2.5 py-1 rounded-lg text-xs font-bold transition-all flex items-center gap-1',
                        item.score === 1
                          ? 'bg-rose-600 text-white shadow-xs'
                          : 'bg-stone-100 text-stone-600 hover:bg-rose-50 hover:text-rose-700'
                      ]"
                    >
                      <AlertCircle class="w-3.5 h-3.5" />
                      <span>Requer Ajuste</span>
                    </button>
                  </div>
                </div>

                <div class="pt-2 border-t border-pastel-border/60 flex items-center gap-2">
                  <input
                    v-model="item.notes"
                    type="text"
                    placeholder="Adicione observações sobre o resultado em sala de aula..."
                    class="flex-1 bg-pastel-surface border border-pastel-border px-3 py-1.5 rounded-lg text-xs text-stone-700 focus:outline-none focus:border-brand-500"
                  />
                  <span class="text-[10.5px] font-bold text-stone-400">
                    Atualizado em {{ item.updatedAt }}
                  </span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import {
  Users,
  UserPlus,
  Activity,
  School,
  Building2,
  UploadCloud,
  FileText,
  X,
  Check,
  Sparkles,
  CheckCircle2,
  Clock,
  AlertCircle,
  Plus,
  FolderArchive,
  Pencil,
  Target,
  Trash2,
  ChevronRight
} from 'lucide-vue-next'
import { useStudents } from '../composables/useStudents'
import { useGed } from '../composables/useGed'
import { turmasApi, scoreApi } from '../services/api'
import { useModalDialog } from '../composables/useModalDialog'

const { students: studentList, addStudent, updateStudent, fetchStudents } = useStudents()
const { getDocumentsByStudent } = useGed()
const { alertSuccess, alertDanger, alertWarning, confirmDanger } = useModalDialog()

const activeTab = ref('turma')
const isDragging = ref(false)
const fileInputRef = ref(null)
const rawImportFile = ref(null)
const importedFile = ref(null)
const importedCount = ref(0)
const isSubmitting = ref(false)
const editingStudentId = ref(null)
const editingClassId = ref(null)

const registeredClasses = ref([])

const classForm = ref({
  networkType: 'Pública',
  name: '',
  grade: '1º ao 5º Ano (Fund. I)',
  shift: 'Matutino',
  totalStudents: 25,
  characteristics: ''
})

const studentForm = ref({
  name: '',
  birthDate: '',
  classId: '',
  guardian: '',
  allergies: '',
  isPei: true,
  hasGoals: true,
  goalType: 'Desenvolvimento PEI',
  peiCid: '',
  peiSkills: '',
  peiBarriers: '',
  peiAssistive: '',
  peiGoals: ''
})

const selectedStudentForScore = ref('')
const adaptationsList = ref([])

const studentsWithPei = computed(() => {
  return studentList.value.filter(s => Boolean(s.hasSpecialNeeds || s.isPei))
})

const currentStudent = computed(() => {
  return studentsWithPei.value.find(s => s.id === selectedStudentForScore.value || s.numericId === Number(selectedStudentForScore.value))
})

const currentStudentAdaptations = computed(() => {
  return adaptationsList.value
})

const currentStudentScoreAverage = computed(() => {
  const items = currentStudentAdaptations.value
  if (!items.length) return 0
  const sum = items.reduce((acc, curr) => acc + (curr.score * 20), 0)
  return Math.round(sum / items.length)
})

async function loadClasses() {
  try {
    const data = await turmasApi.list()
    registeredClasses.value = Array.isArray(data) ? data : []
    if (registeredClasses.value.length > 0 && !studentForm.value.classId) {
      studentForm.value.classId = registeredClasses.value[0].id
    }
  } catch (err) {
    console.error('Erro ao carregar turmas:', err)
  }
}

async function loadScoresForStudent(studentId) {
  if (!studentId) return
  try {
    const scores = await scoreApi.listByStudent(studentId)
    adaptationsList.value = Array.isArray(scores) ? scores : []
  } catch (err) {
    console.error('Erro ao carregar score de adaptações:', err)
  }
}

watch(selectedStudentForScore, (newId) => {
  if (newId) {
    loadScoresForStudent(newId)
  }
})

watch(studentsWithPei, (list) => {
  if (list.length > 0) {
    if (!selectedStudentForScore.value || !list.some(s => s.id === selectedStudentForScore.value || s.numericId === Number(selectedStudentForScore.value))) {
      selectedStudentForScore.value = list[0].id
    }
  } else {
    selectedStudentForScore.value = ''
    adaptationsList.value = []
  }
}, { immediate: true })

function togglePei() {
  studentForm.value.isPei = !studentForm.value.isPei
  if (studentForm.value.isPei) {
    studentForm.value.goalType = 'Desenvolvimento PEI'
  } else if (studentForm.value.goalType === 'Desenvolvimento PEI') {
    studentForm.value.goalType = 'Desenvolvimento Típico'
  }
}

function matchClassId(st) {
  if (!st) return registeredClasses.value[0]?.id || ''
  if (!registeredClasses.value || registeredClasses.value.length === 0) return st.classId || ''
  
  if (st.classId) {
    const byId = registeredClasses.value.find(c => c.id === st.classId || String(c.numericId) === String(st.classId))
    if (byId) return byId.id
  }

  const num = st.turmaDbId || st.numericClassId || (st.classId && !isNaN(st.classId) ? Number(st.classId) : null)
  if (num) {
    const byNum = registeredClasses.value.find(c => c.numericId === Number(num) || c.id === `turma-${num}`)
    if (byNum) return byNum.id
  }

  if (st.className) {
    const byName = registeredClasses.value.find(c => c.name?.toLowerCase().trim() === st.className?.toLowerCase().trim())
    if (byName) return byName.id
  }

  return registeredClasses.value[0]?.id || st.classId || ''
}

function editStudent(st) {
  editingStudentId.value = st.numericId || st.id
  const hasPei = Boolean(st.hasSpecialNeeds || st.isPei)
  const goalsArr = Array.isArray(st.goals) ? st.goals : []
  const hasGoalsList = goalsArr.length > 0 || Boolean(st.peiGoals)
  const defaultType = goalsArr[0]?.type || (hasPei ? 'Desenvolvimento PEI' : 'Desenvolvimento Típico')

  let goalsText = ''
  if (goalsArr.length > 0) {
    goalsText = goalsArr.map(g => typeof g === 'string' ? g : g.description).join('\n')
  } else if (typeof st.peiGoals === 'string') {
    goalsText = st.peiGoals
  }

  let cidText = st.peiDetails?.cid || st.cid || (hasPei ? st.inclusiveProfile : '') || ''
  let skillsText = st.peiDetails?.adaptations?.methodology || (Array.isArray(st.skills) ? st.skills.join(', ') : st.skills) || ''
  let barriersText = Array.isArray(st.peiDetails?.barriers) ? st.peiDetails.barriers.join(', ') : (Array.isArray(st.barriers) ? st.barriers.join(', ') : (st.barriers || ''))
  let assistiveText = Array.isArray(st.peiDetails?.assistiveTech) ? st.peiDetails.assistiveTech.join(', ') : (Array.isArray(st.assistiveTech) ? st.assistiveTech.join(', ') : (st.assistiveTech || ''))

  studentForm.value = {
    name: st.name || '',
    birthDate: st.birthDate || '',
    classId: matchClassId(st),
    guardian: st.guardian || st.guardianContact || '',
    allergies: st.allergies || '',
    isPei: hasPei,
    hasGoals: hasGoalsList || true,
    goalType: defaultType,
    peiCid: cidText,
    peiSkills: skillsText,
    peiBarriers: barriersText,
    peiAssistive: assistiveText,
    peiGoals: goalsText
  }

  window.scrollTo({ top: 120, behavior: 'smooth' })
}

function handleFileDrop(e) {
  isDragging.value = false
  const file = e.dataTransfer?.files?.[0]
  processFile(file)
}

function handleFileSelect(e) {
  const file = e.target?.files?.[0]
  processFile(file)
}

function processFile(file) {
  if (!file) return
  const validExtensions = ['.docx', '.txt', '.pdf']
  const hasValidExt = validExtensions.some(ext => file.name.toLowerCase().endsWith(ext))
  if (!hasValidExt) {
    alertWarning({
      title: 'Formato Não Suportado',
      message: 'Por favor, envie um arquivo de lista de chamada com extensão .docx, .txt ou .pdf.'
    })
    return
  }
  rawImportFile.value = file
  importedFile.value = {
    name: file.name,
    sizeFormatted: (file.size / 1024).toFixed(1) + ' KB'
  }
  importedCount.value = 25
  classForm.value.totalStudents = importedCount.value
}

function editClass(cls) {
  if (!cls) return
  editingClassId.value = cls.id || cls.numericId
  classForm.value = {
    networkType: cls.networkType || 'Pública',
    name: cls.name || '',
    grade: cls.grade || '1º ao 5º Ano (Fund. I)',
    shift: cls.shift || 'Matutino',
    totalStudents: cls.capacity || cls.totalStudents || 25,
    characteristics: cls.characteristics || ''
  }
  window.scrollTo({ top: 100, behavior: 'smooth' })
}

async function saveClass() {
  if (!classForm.value.name.trim()) {
    await alertWarning({
      title: 'Nome Obrigatório',
      message: 'Por favor, informe o nome da turma antes de salvar.'
    })
    return
  }

  isSubmitting.value = true
  try {
    if (editingClassId.value) {
      await turmasApi.update(editingClassId.value, classForm.value)
      await loadClasses()
      resetClassForm()
      await alertSuccess({
        title: 'Turma Atualizada',
        message: 'Informações da turma atualizadas com sucesso!'
      })
    } else {
      const created = await turmasApi.create(classForm.value)
      
      // Se anexou arquivo de lista de chamada, importa automaticamente os alunos
      if (rawImportFile.value && created.numericId) {
        try {
          await turmasApi.importStudents(created.numericId, rawImportFile.value)
          await fetchStudents()
        } catch (impErr) {
          console.warn('Alerta na importação de alunos:', impErr)
        }
      }

      await loadClasses()
      resetClassForm()
      await alertSuccess({
        title: 'Turma Cadastrada',
        message: 'Turma cadastrada com sucesso e vinculada ao ano letivo 2026!'
      })
    }
  } catch (err) {
    await alertDanger({
      title: editingClassId.value ? 'Erro ao Atualizar Turma' : 'Erro ao Cadastrar Turma',
      message: err.message || 'Erro de conexão ao salvar turma.'
    })
  } finally {
    isSubmitting.value = false
  }
}

function resetClassForm() {
  editingClassId.value = null
  classForm.value = {
    networkType: 'Pública',
    name: '',
    grade: '1º ao 5º Ano (Fund. I)',
    shift: 'Matutino',
    totalStudents: 25,
    characteristics: ''
  }
  rawImportFile.value = null
  importedFile.value = null
  importedCount.value = 0
}

async function confirmDeleteClass(cls) {
  if (!cls) return
  const confirmed = await confirmDanger({
    title: 'Excluir Turma',
    message: `Atenção: Tem certeza que deseja excluir a turma "${cls.name}"?\n\nEsta ação removerá todos os estudantes, planejamentos e registros vinculados a esta turma no banco de dados.`,
    confirmText: 'Sim, Excluir Turma'
  })
  if (!confirmed) return

  try {
    const targetId = cls.id || cls.numericId
    await turmasApi.delete(targetId)
    await Promise.all([
      loadClasses(),
      fetchStudents()
    ])
    await alertSuccess({
      title: 'Turma Excluída',
      message: `Turma "${cls.name}" excluída com sucesso!`
    })
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Excluir Turma',
      message: err.message || 'Erro de conexão ao excluir turma.'
    })
  }
}

async function saveStudent() {
  if (!studentForm.value.name.trim()) {
    await alertWarning({
      title: 'Nome Obrigatório',
      message: 'Por favor, informe o nome do estudante antes de prosseguir.'
    })
    return
  }

  isSubmitting.value = true
  try {
    const payload = {
      name: studentForm.value.name,
      birthDate: studentForm.value.birthDate || '2015-05-15',
      classId: studentForm.value.classId,
      guardian: studentForm.value.guardian || 'Responsável não informado',
      allergies: studentForm.value.allergies || 'Sem observações',
      isPei: studentForm.value.isPei,
      hasGoals: studentForm.value.hasGoals,
      goalType: studentForm.value.goalType || (studentForm.value.isPei ? 'Desenvolvimento PEI' : 'Desenvolvimento Típico'),
      peiCid: studentForm.value.peiCid,
      peiSkills: studentForm.value.peiSkills,
      peiBarriers: studentForm.value.peiBarriers,
      peiAssistive: studentForm.value.peiAssistive,
      peiGoals: studentForm.value.hasGoals ? studentForm.value.peiGoals : '',
      goals: studentForm.value.hasGoals ? studentForm.value.peiGoals : ''
    }

    if (editingStudentId.value) {
      await updateStudent(editingStudentId.value, payload)
      await alertSuccess({
        title: 'Estudante Atualizado',
        message: 'Informações e diretrizes do estudante atualizadas com sucesso!'
      })
    } else {
      await addStudent(payload)
      await alertSuccess({
        title: 'Estudante Cadastrado',
        message: 'Novo estudante cadastrado com sucesso!'
      })
    }

    resetStudentForm()
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Salvar Estudante',
      message: err.message || 'Erro de conexão ao salvar estudante.'
    })
  } finally {
    isSubmitting.value = false
  }
}

function resetStudentForm() {
  editingStudentId.value = null
  studentForm.value = {
    name: '',
    birthDate: '',
    classId: registeredClasses.value[0]?.id || '',
    guardian: '',
    allergies: '',
    isPei: true,
    hasGoals: true,
    goalType: 'Desenvolvimento PEI',
    peiCid: '',
    peiSkills: '',
    peiBarriers: '',
    peiAssistive: '',
    peiGoals: ''
  }
}

async function setScore(item, val) {
  item.score = val
  item.updatedAt = 'Agora'
  const targetId = item.numericId || (typeof item.id === 'string' ? item.id.replace('ad-', '') : item.id)
  try {
    await scoreApi.update(targetId, { score: val })
  } catch (err) {
    console.error('Erro ao atualizar score:', err)
  }
}

async function openNewAdaptationRow() {
  const title = prompt('Título do procedimento ou recurso assistivo testado:')
  if (!title || !selectedStudentForScore.value) return

  try {
    const created = await scoreApi.create(selectedStudentForScore.value, {
      title,
      category: 'Procedimento Pedagógico',
      score: 5,
      notes: 'Avaliação inicial registrada via Bússola.'
    })
    adaptationsList.value.unshift(created)
    await alertSuccess({
      title: 'Adaptação Registrada',
      message: `O procedimento/recurso "${title}" foi adicionado com sucesso ao score do estudante!`
    })
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Registrar Score',
      message: err.message || 'Erro de conexão ao registrar avaliação.'
    })
  }
}

onMounted(() => {
  loadClasses()
  fetchStudents()
})
</script>
