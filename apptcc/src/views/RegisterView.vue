<template>
  <div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 bg-white p-5 rounded-2xl border border-pastel-border shadow-soft">
      <div>
        <div class="flex items-center gap-2">
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Central de Cadastros</h2>
          <span class="text-xs font-bold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-700">
            Turmas, Alunos & PEI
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
          <span>Turmas</span>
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
          <span>Alunos & PEI</span>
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
          <h3 class="font-black text-base text-stone-900">Cadastrar Nova Turma</h3>
          <span class="text-xs text-stone-500 font-medium">Campos com preenchimento assistido</span>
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
              placeholder="Descreva o perfil coletivo, dinâmicas de sala, pontos de atenção sensorial ou comportamental e rotina da turma..."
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
              type="button"
              @click="resetClassForm"
              class="px-4 py-2 rounded-xl border border-pastel-border text-xs font-bold text-stone-600 hover:bg-stone-50"
            >
              Limpar
            </button>
            <button
              type="submit"
              class="px-5 py-2 rounded-xl bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold shadow-md shadow-brand-500/20 transition-all flex items-center gap-2"
            >
              <Check class="w-4 h-4" />
              <span>Salvar Turma</span>
            </button>
          </div>
        </form>
      </div>

      <div class="space-y-4">
        <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
          <div class="flex items-center justify-between">
            <h3 class="font-black text-sm text-stone-900">Turmas Cadastradas</h3>
            <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-brand-100 text-brand-700">
              {{ registeredClasses.length }} turmas
            </span>
          </div>

          <div class="space-y-3">
            <div
              v-for="cls in registeredClasses"
              :key="cls.id"
              class="p-3.5 rounded-xl border border-pastel-border bg-pastel-surface/40 hover:border-brand-300 transition-all space-y-2"
            >
              <div class="flex items-start justify-between">
                <div>
                  <h4 class="text-xs font-black text-stone-900">{{ cls.name }}</h4>
                  <p class="text-[11px] text-stone-500">{{ cls.shift }} &bull; {{ cls.networkType }}</p>
                </div>
                <span class="text-[10px] font-bold px-1.5 py-0.5 rounded bg-brand-100 text-brand-800">
                  {{ cls.totalStudents }} alunos
                </span>
              </div>
              <p class="text-[11px] text-stone-600 line-clamp-2">
                {{ cls.characteristics }}
              </p>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-else-if="activeTab === 'aluno'" class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <div class="lg:col-span-2 bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex items-center justify-between border-b border-pastel-border/70 pb-3">
          <div>
            <h3 class="font-black text-base text-stone-900">Cadastro Flexível de Estudante</h3>
            <p class="text-xs text-pastel-muted">Inicie com cadastro simples e expanda para PEI com um clique</p>
          </div>
          <div class="flex items-center gap-2">
            <span class="text-xs font-bold text-stone-700">Protocolo PEI</span>
            <button
              type="button"
              @click="studentForm.isPei = !studentForm.isPei"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors focus:outline-none',
                studentForm.isPei ? 'bg-brand-500' : 'bg-stone-300'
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
                  {{ cls.name }} ({{ cls.shift }})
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

          <div
            v-if="studentForm.isPei"
            class="p-5 rounded-2xl bg-amber-50/60 border border-amber-200/90 space-y-4 animate-in fade-in"
          >
            <div class="flex items-center gap-2 pb-2 border-b border-amber-200">
              <Sparkles class="w-4 h-4 text-brand-600" />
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

            <div>
              <label class="block text-xs font-bold text-amber-900 uppercase tracking-wider mb-1">
                Metas e Objetivos Pedagógicos (Curto e Médio Prazo)
              </label>
              <textarea
                v-model="studentForm.peiGoals"
                rows="2"
                placeholder="Ex: Meta 1: Concluir atividades autônomas de 20min; Meta 2: Fortalecer interação em pares..."
                class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
              ></textarea>
            </div>
          </div>

          <div class="pt-3 flex justify-end gap-3 border-t border-pastel-border/70">
            <button
              type="button"
              @click="resetStudentForm"
              class="px-4 py-2 rounded-xl border border-pastel-border text-xs font-bold text-stone-600 hover:bg-stone-50"
            >
              Limpar
            </button>
            <button
              type="submit"
              class="px-5 py-2 rounded-xl bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold shadow-md shadow-brand-500/20 transition-all flex items-center gap-2"
            >
              <Check class="w-4 h-4" />
              <span>Salvar Estudante</span>
            </button>
          </div>
        </form>
      </div>

      <div class="space-y-4">
        <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
          <div class="flex items-center justify-between">
            <h3 class="font-black text-sm text-stone-900">Estudantes Cadastrados</h3>
            <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-brand-100 text-brand-700">
              {{ studentList.length }} alunos
            </span>
          </div>

          <div class="space-y-2.5 max-h-[500px] overflow-y-auto pr-1">
            <div
              v-for="st in studentList"
              :key="st.id"
              class="p-3 rounded-xl border border-pastel-border bg-pastel-surface/40 hover:border-brand-300 transition-all flex items-center justify-between"
            >
              <div class="flex items-center gap-3">
                <div class="w-9 h-9 rounded-full bg-brand-100 border border-brand-200 flex items-center justify-center text-brand-800 font-extrabold text-xs">
                  {{ st.initials }}
                </div>
                <div>
                  <h4 class="text-xs font-bold text-stone-900 leading-tight">{{ st.name }}</h4>
                  <p class="text-[10.5px] text-stone-500">{{ st.className || 'Sem turma' }}</p>
                </div>
              </div>
              <div class="flex items-center gap-2">
                <router-link
                  to="/ged"
                  class="text-[10.5px] font-bold text-brand-700 bg-brand-50 hover:bg-brand-500 hover:text-white border border-brand-200/80 px-2.5 py-1 rounded-lg flex items-center gap-1.5 transition-all shadow-xs"
                  title="Ver e incluir documentos deste estudante no GED"
                >
                  <FolderArchive class="w-3.5 h-3.5" />
                  <span>{{ getDocumentsByStudent(st.id).length }} GED</span>
                </router-link>
                <span
                  :class="[
                    'text-[10px] font-bold px-2 py-0.5 rounded-full',
                    st.hasSpecialNeeds ? 'bg-amber-100 text-amber-800' : 'bg-stone-100 text-stone-600'
                  ]"
                >
                  {{ st.hasSpecialNeeds ? 'PEI Ativo' : 'Regular' }}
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

          <div class="flex items-center gap-2">
            <label class="text-xs font-bold text-stone-700">Aluno Selecionado:</label>
            <select
              v-model="selectedStudentForScore"
              class="bg-pastel-surface border border-pastel-border px-3 py-1.5 rounded-xl text-xs font-bold text-stone-800 focus:outline-none focus:border-brand-500"
            >
              <option
                v-for="st in studentsWithPei"
                :key="st.id"
                :value="st.id"
              >
                {{ st.name }} ({{ st.inclusiveProfile }})
              </option>
            </select>
          </div>
        </div>

        <div v-if="currentStudent" class="space-y-6">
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
                class="px-3 py-1 rounded-lg bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold flex items-center gap-1.5 transition-all shadow-xs"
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
import { ref, computed } from 'vue'
import { initialStudents, initialClasses } from '../data/mockData.js'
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
  FolderArchive
} from 'lucide-vue-next'
import { useStudents } from '../composables/useStudents'
import { useGed } from '../composables/useGed'

const { students: studentList, addStudent } = useStudents()
const { getDocumentsByStudent } = useGed()

const activeTab = ref('turma')
const isDragging = ref(false)
const fileInputRef = ref(null)
const importedFile = ref(null)
const importedCount = ref(0)

const registeredClasses = ref([
  ...initialClasses,
  {
    id: 'turma-pub-1',
    name: '4º Ano B - Fundamental I',
    shift: 'Matutino',
    networkType: 'Pública',
    totalStudents: 28,
    characteristics: 'Turma participativa com ritmo dinâmico. Presença de 2 alunos com adaptação sensorial.'
  }
])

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
  peiCid: '',
  peiSkills: '',
  peiBarriers: '',
  peiAssistive: '',
  peiGoals: ''
})

const selectedStudentForScore = ref(initialStudents[0].id)

const adaptationsMock = ref([
  {
    studentId: 'alu-01',
    id: 'ad-1',
    title: 'Time Timer visual de contagem regressiva',
    category: 'Tecnologia Assistiva / Sensorial',
    score: 5,
    notes: 'Aumentou a previsibilidade das transições e reduziu a ansiedade.',
    updatedAt: '12/03/2026'
  },
  {
    studentId: 'alu-01',
    id: 'ad-2',
    title: 'Divisão de instruções em micro-etapas (máx. 2 ordens)',
    category: 'Metodologia / Comunicação',
    score: 5,
    notes: 'Excelente compreensão ao utilizar o checklist impresso.',
    updatedAt: '10/03/2026'
  },
  {
    studentId: 'alu-01',
    id: 'ad-3',
    title: 'Abafador de ruído em atividades de grupo',
    category: 'Recurso Ambiental',
    score: 3,
    notes: 'Funciona bem no início, mas o aluno retirou após 20 minutos.',
    updatedAt: '08/03/2026'
  },
  {
    studentId: 'alu-02',
    id: 'ad-4',
    title: 'Prancha didática em alto contraste (fundo escuro)',
    category: 'Recurso Visual',
    score: 5,
    notes: 'Leitura rápida sem queixa de fadiga visual.',
    updatedAt: '14/03/2026'
  },
  {
    studentId: 'alu-02',
    id: 'ad-5',
    title: 'Plano inclinado para suporte de cadernos',
    category: 'Ergonomia Assistiva',
    score: 3,
    notes: 'Necessita ajuste de altura da carteira.',
    updatedAt: '11/03/2026'
  }
])

const studentsWithPei = computed(() => {
  return studentList.value.filter(s => s.hasSpecialNeeds)
})

const currentStudent = computed(() => {
  return studentList.value.find(s => s.id === selectedStudentForScore.value)
})

const currentStudentAdaptations = computed(() => {
  return adaptationsMock.value.filter(a => a.studentId === selectedStudentForScore.value)
})

const currentStudentScoreAverage = computed(() => {
  const items = currentStudentAdaptations.value
  if (!items.length) return 0
  const sum = items.reduce((acc, curr) => acc + (curr.score * 20), 0)
  return Math.round(sum / items.length)
})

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
  const validExtensions = ['.docx', '.pdf']
  const hasValidExt = validExtensions.some(ext => file.name.toLowerCase().endsWith(ext))
  if (!hasValidExt) {
    alert('Por favor, envie um arquivo com extensão .docx ou .pdf')
    return
  }
  importedFile.value = {
    name: file.name,
    sizeFormatted: (file.size / 1024).toFixed(1) + ' KB'
  }
  importedCount.value = Math.floor(Math.random() * 12) + 18
  classForm.value.totalStudents = importedCount.value
}

function saveClass() {
  const newClass = {
    id: 'turma-' + Date.now(),
    name: classForm.value.name,
    shift: classForm.value.shift,
    networkType: classForm.value.networkType,
    totalStudents: classForm.value.totalStudents,
    characteristics: classForm.value.characteristics || 'Turma cadastrada via Bússola.'
  }
  registeredClasses.value.unshift(newClass)
  resetClassForm()
  alert('Turma cadastrada com sucesso!')
}

function resetClassForm() {
  classForm.value = {
    networkType: 'Pública',
    name: '',
    grade: '1º ao 5º Ano (Fund. I)',
    shift: 'Matutino',
    totalStudents: 25,
    characteristics: ''
  }
  importedFile.value = null
  importedCount.value = 0
}

function saveStudent() {
  const foundClass = registeredClasses.value.find(c => c.id === studentForm.value.classId)
  const newStudent = {
    id: 'alu-' + Date.now(),
    name: studentForm.value.name,
    initials: studentForm.value.name.split(' ').map(n => n[0]).slice(0, 2).join(''),
    birthDate: studentForm.value.birthDate,
    classId: studentForm.value.classId,
    className: foundClass ? foundClass.name : 'Sem vínculo',
    guardian: studentForm.value.guardian,
    allergies: studentForm.value.allergies || 'Sem observações',
    hasSpecialNeeds: studentForm.value.isPei,
    inclusiveProfile: studentForm.value.isPei ? (studentForm.value.peiCid || 'PEI Cadastrado') : 'Desenvolvimento Típico',
    peiStatus: studentForm.value.isPei ? 'Atualizado' : 'Não Aplicável'
  }
  addStudent(newStudent)
  resetStudentForm()
  alert('Estudante cadastrado com sucesso!')
}

function resetStudentForm() {
  studentForm.value = {
    name: '',
    birthDate: '',
    classId: '',
    guardian: '',
    allergies: '',
    isPei: true,
    peiCid: '',
    peiSkills: '',
    peiBarriers: '',
    peiAssistive: '',
    peiGoals: ''
  }
}

function setScore(item, val) {
  item.score = val
  item.updatedAt = 'Agora'
}

function openNewAdaptationRow() {
  const title = prompt('Título do procedimento ou recurso assistivo testado:')
  if (!title) return
  adaptationsMock.value.unshift({
    studentId: selectedStudentForScore.value,
    id: 'ad-' + Date.now(),
    title,
    category: 'Procedimento Pedagógico',
    score: 5,
    notes: 'Avaliação inicial registrada.',
    updatedAt: 'Agora'
  })
}
</script>
