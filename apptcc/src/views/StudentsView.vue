<template>
  <div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 bg-white p-6 rounded-2xl border border-pastel-border shadow-soft">
      <div>
        <div class="flex items-center gap-2">
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Gestão de Alunos</h2>
          <span class="px-2.5 py-0.5 rounded-full text-xs font-bold bg-brand-100 text-brand-800 border border-brand-200">
            {{ students.length }} Alunos Cadastrados
          </span>
        </div>
        <p class="text-xs text-pastel-muted mt-1">
          Acompanhamento individualizado, diagnósticos clínicos, adaptações metodológicas e tecnologia assistiva.
        </p>
      </div>

      <div class="flex items-center gap-2.5">
        <div class="flex bg-pastel-surface p-1 rounded-xl border border-pastel-border text-xs font-semibold text-stone-600">
          <button
            @click="filterSpecial = 'all'"
            :class="['px-3 py-1.5 rounded-lg transition-all', filterSpecial === 'all' ? 'bg-white text-brand-700 shadow-sm font-bold' : '']"
          >
            Todos ({{ students.length }})
          </button>
          <button
            @click="filterSpecial = 'pei'"
            :class="['px-3 py-1.5 rounded-lg transition-all flex items-center gap-1.5', filterSpecial === 'pei' ? 'bg-white text-brand-700 shadow-sm font-bold' : '']"
          >
            <span class="w-2 h-2 rounded-full bg-brand-500"></span>
            <span>Com PEI ({{ peiCount }})</span>
          </button>
        </div>

        <button
          @click="openCreateModal"
          class="flex items-center gap-2 px-4 py-2 bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white rounded-xl text-xs font-bold transition-all shadow-md shadow-emerald-600/25 cursor-pointer"
        >
          <UserPlus class="w-4 h-4" />
          <span>Cadastrar Aluno</span>
        </button>
      </div>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5">
      <div
        v-for="student in filteredStudents"
        :key="student.id"
        class="bg-white rounded-2xl border border-pastel-border p-5 hover:border-brand-300 hover:shadow-soft-hover transition-all duration-200 flex flex-col justify-between group relative overflow-hidden"
      >
        <div
          v-if="student.hasSpecialNeeds"
          class="absolute top-0 right-0 w-28 h-28 bg-gradient-to-bl from-brand-100/60 via-brand-50/20 to-transparent rounded-bl-full pointer-events-none"
        ></div>

        <div>
          <div class="flex items-start justify-between gap-3 mb-4">
            <div class="flex items-center gap-3">
              <div class="relative">
                <div class="w-12 h-12 rounded-2xl bg-gradient-to-br from-brand-100 to-amber-100 border-2 border-brand-200 flex items-center justify-center text-brand-900 font-black text-sm shadow-sm group-hover:border-brand-400 transition-colors">
                  {{ student.initials }}
                </div>
                <span
                  v-if="student.hasSpecialNeeds"
                  class="absolute -bottom-1 -right-1 w-4 h-4 bg-brand-500 border-2 border-white rounded-full flex items-center justify-center text-white"
                  title="Perfil Inclusivo Ativo"
                >
                  <Sparkles class="w-2.5 h-2.5" />
                </span>
              </div>
              <div>
                <h3 class="font-bold text-sm text-stone-900 group-hover:text-brand-700 transition-colors">
                  {{ student.name }}
                </h3>
                <p class="text-xs text-pastel-muted flex items-center gap-1 mt-0.5">
                  <GraduationCap class="w-3 h-3 text-stone-400" />
                  <span>{{ student.className }}</span>
                </p>
              </div>
            </div>

            <span
              v-if="student.hasSpecialNeeds"
              :class="[
                'text-[10px] font-extrabold px-2.5 py-1 rounded-full border shadow-sm',
                student.peiStatus === 'Atualizado'
                  ? 'bg-emerald-50 text-emerald-700 border-emerald-200'
                  : 'bg-amber-50 text-amber-700 border-amber-200'
              ]"
            >
              PEI: {{ student.peiStatus }}
            </span>
            <span
              v-else
              class="text-[10px] font-semibold px-2 py-0.5 rounded-full bg-stone-100 text-stone-600"
            >
              Regular
            </span>
          </div>

          <div class="mb-4">
            <div
              v-if="student.hasSpecialNeeds"
              class="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg bg-pastel-peach/70 border border-brand-200/80 text-brand-900 text-xs font-bold"
            >
              <HeartHandshake class="w-3.5 h-3.5 text-brand-600 flex-shrink-0" />
              <span class="truncate">{{ student.inclusiveProfile }}</span>
            </div>
            <div
              v-else
              class="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-stone-100 text-stone-600 text-xs font-medium"
            >
              <CheckCircle2 class="w-3.5 h-3.5 text-stone-400" />
              <span>Desenvolvimento Típico</span>
            </div>
          </div>

          <div class="space-y-2 text-xs bg-pastel-surface/80 p-3.5 rounded-xl border border-pastel-border/60">
            <div class="flex items-center justify-between text-stone-600">
              <span class="text-pastel-muted">Responsável:</span>
              <span class="font-medium text-stone-800 truncate max-w-[170px]">{{ student.guardian }}</span>
            </div>
            <div class="flex items-center justify-between text-stone-600">
              <span class="text-pastel-muted">Alergias / Restrições:</span>
              <span
                :class="[
                  'font-medium truncate max-w-[170px]',
                  student.allergies.includes('Sem') ? 'text-stone-500' : 'text-rose-700 font-bold'
                ]"
              >
                {{ student.allergies }}
              </span>
            </div>
            <div v-if="student.hasSpecialNeeds" class="flex items-center justify-between text-stone-600 pt-1 border-t border-stone-200/60">
              <span class="text-pastel-muted">CID / Código:</span>
              <span class="font-mono text-[11px] font-bold text-stone-700">{{ student.peiDetails?.cid?.split(' ')[0] }}</span>
            </div>
          </div>
        </div>

        <div class="mt-4 pt-3 border-t border-stone-100 flex items-center justify-between">
          <span class="text-[11px] text-pastel-muted">
            {{ student.hasSpecialNeeds ? `Última revisão: ${student.lastReview}` : 'Cadastro atualizado' }}
          </span>

          <div class="flex items-center gap-1.5">
            <router-link
              to="/ged"
              class="px-2.5 py-1 bg-pastel-sand hover:bg-brand-100 text-brand-800 rounded-lg text-xs font-bold transition-all flex items-center gap-1 border border-brand-200/60"
              title="Documentos GED deste estudante"
            >
              <FolderArchive class="w-3.5 h-3.5 text-brand-600" />
              <span>{{ getDocumentsByStudent(student.id).length }} GED</span>
            </router-link>
            <button
              @click="openStudentDetail(student)"
              class="px-3 py-1.5 bg-brand-50 hover:bg-brand-500 hover:text-white text-brand-700 rounded-lg text-xs font-bold transition-all flex items-center gap-1 cursor-pointer"
            >
              <span>{{ student.hasSpecialNeeds ? 'Ver PEI Detalhado' : 'Ver Ficha' }}</span>
              <ArrowRight class="w-3.5 h-3.5" />
            </button>
            <button
              type="button"
              @click.stop="confirmDeleteStudent(student)"
              class="p-1.5 rounded-lg text-stone-400 hover:text-rose-600 hover:bg-rose-50 transition-colors cursor-pointer"
              title="Excluir estudante"
            >
              <Trash2 class="w-3.5 h-3.5" />
            </button>
          </div>
        </div>
      </div>
    </div>

    <div
      v-if="isModalOpen"
      class="fixed inset-0 bg-stone-900/40 backdrop-blur-sm z-50 flex items-center justify-center p-4 overflow-y-auto"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-3xl w-full max-h-[90vh] flex flex-col overflow-hidden animate-in fade-in zoom-in-95 duration-200">
        <div class="p-5 bg-pastel-sand border-b border-pastel-border flex items-center justify-between flex-shrink-0">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-2xl bg-brand-500 flex items-center justify-center text-white shadow-md shadow-brand-500/20">
              <UserCheck class="w-5 h-5" />
            </div>
            <div>
              <h3 class="text-base font-extrabold text-stone-900">
                {{ isEditing ? 'Ficha & PEI de ' + currentStudent.name : 'Novo Cadastro de Aluno' }}
              </h3>
              <p class="text-xs text-pastel-muted">Preencha os dados cadastrais e as diretrizes do plano individualizado</p>
            </div>
          </div>

          <button
            @click="isModalOpen = false"
            class="p-2 rounded-xl text-stone-400 hover:text-stone-700 hover:bg-stone-100 transition-colors"
          >
            <X class="w-5 h-5" />
          </button>
        </div>

        <div class="p-6 overflow-y-auto space-y-6 flex-1">
          <div class="space-y-4">
            <h4 class="text-xs font-bold uppercase tracking-wider text-stone-500 flex items-center gap-2">
              <User class="w-4 h-4 text-brand-500" />
              <span>1. Dados Básicos do Aluno</span>
            </h4>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">Nome Completo</label>
                <input
                  v-model="form.name"
                  type="text"
                  placeholder="Ex: Lucas Gabriel Oliveira"
                  class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
                />
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">Iniciais (Avatar)</label>
                <input
                  v-model="form.initials"
                  type="text"
                  placeholder="Ex: LG"
                  maxlength="3"
                  class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
                />
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">Data de Nascimento</label>
                <input
                  v-model="form.birthDate"
                  type="date"
                  class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
                />
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">Turma / Turno</label>
                <select
                  v-model="form.classId"
                  class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
                >
                  <option value="" disabled>{{ registeredClasses.length === 0 ? 'Carregando turmas cadastradas...' : 'Selecione uma turma criada' }}</option>
                  <option v-for="cls in registeredClasses" :key="cls.id" :value="cls.id">
                    {{ cls.name }} - {{ cls.shift }} ({{ cls.grade }})
                  </option>
                  <option v-if="form.className && form.classId && !registeredClasses.some(c => c.id === form.classId)" :value="form.classId">
                    {{ form.className }}
                  </option>
                </select>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">Responsável Legal & Telefone</label>
                <input
                  v-model="form.guardian"
                  type="text"
                  placeholder="Ex: Mariana Silva (Mãe) - (11) 98765-4321"
                  class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
                />
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">Alergias / Restrições Médicas</label>
                <input
                  v-model="form.allergies"
                  type="text"
                  placeholder="Ex: Amendoim, Glúten ou 'Sem alergias registradas'"
                  class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
                />
              </div>
            </div>
          </div>

          <div class="p-5 rounded-2xl border-2 transition-all" :class="form.hasSpecialNeeds ? 'bg-pastel-peach/30 border-brand-400/80 shadow-soft' : 'bg-stone-50 border-stone-200'">
            <div class="flex items-center justify-between">
              <div class="flex items-center gap-3">
                <div :class="['w-9 h-9 rounded-xl flex items-center justify-center transition-colors', form.hasSpecialNeeds ? 'bg-brand-500 text-white' : 'bg-stone-200 text-stone-500']">
                  <Sparkles class="w-5 h-5" />
                </div>
                <div>
                  <h4 class="text-sm font-black text-stone-900">Necessidades Especiais & AEE (Ativação de PEI)</h4>
                  <p class="text-xs text-pastel-muted">
                    Ative para abrir o formulário granular com adaptações metodológicas, CID e acessibilidade.
                  </p>
                </div>
              </div>

              <label class="relative inline-flex items-center cursor-pointer">
                <input
                  type="checkbox"
                  v-model="form.hasSpecialNeeds"
                  class="sr-only peer"
                />
                <div class="w-12 h-6 bg-stone-300 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-stone-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:bg-brand-500"></div>
              </label>
            </div>

            <div v-if="form.hasSpecialNeeds" class="mt-6 pt-5 border-t border-brand-200/70 space-y-5 animate-in slide-in-from-top-2 duration-300">
              <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                  <label class="block text-xs font-bold text-stone-700 mb-1">Perfil Inclusivo Principal</label>
                  <select
                    v-model="form.inclusiveProfile"
                    class="w-full bg-white border border-brand-300 rounded-xl px-3.5 py-2 text-xs font-semibold text-brand-900 focus:outline-none focus:ring-2 focus:ring-brand-500/20"
                  >
                    <option value="TEA - Nível 1 de Suporte">TEA - Nível 1 de Suporte</option>
                    <option value="TEA - Nível 2 de Suporte">TEA - Nível 2 de Suporte</option>
                    <option value="TDAH - Misto">TDAH - Apresentação Combinada</option>
                    <option value="Baixa Visão">Baixa Visão / Visão Subnormal</option>
                    <option value="Surdez / Usuária de LIBRAS">Surdez / Usuária de LIBRAS</option>
                    <option value="Altas Habilidades / Superdotação">Altas Habilidades / Superdotação</option>
                    <option value="Deficiência Intelectual">Deficiência Intelectual</option>
                  </select>
                </div>

                <div>
                  <label class="block text-xs font-bold text-stone-700 mb-1">Diagnóstico Clínico / CID-11 ou CID-10</label>
                  <input
                    v-model="form.peiDetails.cid"
                    type="text"
                    placeholder="Ex: F84.0 (Transtorno do Espectro Autista)"
                    class="w-full bg-white border border-brand-300 rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:ring-2 focus:ring-brand-500/20"
                  />
                </div>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">Barreiras de Aprendizagem & Sensoriais Identificadas</label>
                <textarea
                  v-model="barriersText"
                  rows="2"
                  placeholder="Liste uma barreira por linha (Ex: Hipersensibilidade a ruídos repentinos...)"
                  class="w-full bg-white border border-brand-300 rounded-xl p-3 text-xs text-stone-800 focus:outline-none focus:ring-2 focus:ring-brand-500/20"
                ></textarea>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">Recursos de Tecnologia Assistiva & Acessibilidade</label>
                <textarea
                  v-model="techText"
                  rows="2"
                  placeholder="Liste os recursos necessários (Ex: Abafador de ruídos, rotina visual em pictogramas PECS, fonte 22pt...)"
                  class="w-full bg-white border border-brand-300 rounded-xl p-3 text-xs text-stone-800 focus:outline-none focus:ring-2 focus:ring-brand-500/20"
                ></textarea>
              </div>

              <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                  <label class="block text-xs font-bold text-stone-700 mb-1">Adaptação Metodológica na Sala</label>
                  <textarea
                    v-model="form.peiDetails.adaptations.methodology"
                    rows="3"
                    placeholder="Ex: Antecipação visual das etapas, instruções divididas em etapas curtas..."
                    class="w-full bg-white border border-brand-300 rounded-xl p-3 text-xs text-stone-800 focus:outline-none focus:ring-2 focus:ring-brand-500/20"
                  ></textarea>
                </div>

                <div>
                  <label class="block text-xs font-bold text-stone-700 mb-1">Adaptação de Avaliações & Provas</label>
                  <textarea
                    v-model="form.peiDetails.adaptations.evaluation"
                    rows="3"
                    placeholder="Ex: Tempo estendido (+50%), apoio de imagens, leitura mediada..."
                    class="w-full bg-white border border-brand-300 rounded-xl p-3 text-xs text-stone-800 focus:outline-none focus:ring-2 focus:ring-brand-500/20"
                  ></textarea>
                </div>

                <div>
                  <label class="block text-xs font-bold text-stone-700 mb-1">Adequação do Espaço Físico & Iluminação</label>
                  <input
                    v-model="form.peiDetails.adaptations.accessibility"
                    type="text"
                    placeholder="Ex: Primeira fileira longe de portas e janelas"
                    class="w-full bg-white border border-brand-300 rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:ring-2 focus:ring-brand-500/20"
                  />
                </div>

                <div>
                  <label class="block text-xs font-bold text-stone-700 mb-1">Suporte Socioemocional & Autorregulação</label>
                  <input
                    v-model="form.peiDetails.adaptations.socialEmotional"
                    type="text"
                    placeholder="Ex: Cartão de pausa acordado, espaço de autorregulação"
                    class="w-full bg-white border border-brand-300 rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:ring-2 focus:ring-brand-500/20"
                  />
                </div>
              </div>
            </div>

            <!-- 3. Documentos Vinculados no GED -->
            <div class="space-y-3 pt-3 border-t border-pastel-border/70">
              <div class="flex items-center justify-between">
                <h4 class="text-xs font-bold uppercase tracking-wider text-stone-500 flex items-center gap-2">
                  <FolderArchive class="w-4 h-4 text-brand-500" />
                  <span>3. Documentos no GED vinculados a este estudante ({{ studentGedDocuments.length }})</span>
                </h4>
                <button
                  type="button"
                  @click="handleCadastrarDocumento"
                  class="text-[11px] font-bold text-brand-700 hover:text-brand-900 flex items-center gap-1 cursor-pointer"
                >
                  <Plus class="w-3.5 h-3.5" />
                  <span>Cadastrar Documento</span>
                </button>
              </div>

              <div v-if="studentGedDocuments.length > 0" class="space-y-2">
                <div
                  v-for="doc in studentGedDocuments"
                  :key="doc.id"
                  class="p-3 bg-pastel-surface rounded-xl border border-pastel-border flex items-center justify-between gap-3 text-xs"
                >
                  <div class="flex items-center gap-2.5 min-w-0">
                    <div class="w-8 h-8 rounded-lg bg-brand-100 text-brand-700 flex items-center justify-center flex-shrink-0">
                      <FileText class="w-4 h-4" />
                    </div>
                    <div class="min-w-0">
                      <p class="font-bold text-stone-900 truncate">{{ doc.title }}</p>
                      <p class="text-[10.5px] text-pastel-muted">
                        {{ doc.category }} &bull; {{ doc.format }} &bull; {{ doc.fileSize }}
                      </p>
                    </div>
                  </div>
                  <button
                    type="button"
                    @click="downloadDoc(doc)"
                    class="px-2.5 py-1 bg-white hover:bg-brand-500 hover:text-white border border-brand-200 text-brand-700 rounded-lg font-bold text-[11px] transition-colors flex items-center gap-1 flex-shrink-0 cursor-pointer"
                  >
                    <Download class="w-3 h-3" />
                    <span>Baixar</span>
                  </button>
                </div>
              </div>

              <div
                v-else
                class="p-4 rounded-xl bg-stone-50 border border-dashed border-stone-200 text-center text-xs text-stone-500 space-y-2"
              >
                <p>Nenhum documento do GED vinculado a este estudante ainda.</p>
                <button
                  type="button"
                  @click="handleCadastrarDocumento"
                  class="inline-flex items-center gap-1.5 px-3 py-1.5 bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white rounded-lg font-bold text-xs shadow-xs cursor-pointer"
                >
                  <Plus class="w-3.5 h-3.5" />
                  <span>Cadastrar Documento</span>
                </button>
              </div>
            </div>
          </div>
        </div>

        <div class="p-5 bg-pastel-sand border-t border-pastel-border flex items-center justify-between flex-shrink-0">
          <div class="flex items-center gap-2">
            <button
              @click="isModalOpen = false"
              class="px-4 py-2 text-xs font-bold text-stone-600 hover:text-stone-900 rounded-xl cursor-pointer"
            >
              Cancelar
            </button>
            <button
              v-if="isEditing"
              type="button"
              @click="confirmDeleteStudent(currentStudent)"
              class="px-3.5 py-2 text-xs font-bold text-rose-700 bg-rose-50 hover:bg-rose-100 hover:text-rose-800 rounded-xl transition-all border border-rose-200 shadow-xs flex items-center gap-1.5 cursor-pointer"
              title="Excluir este aluno definitivamente"
            >
              <Trash2 class="w-4 h-4 text-rose-600" />
              <span>Excluir Aluno</span>
            </button>
          </div>

          <button
            @click="saveStudent"
            class="px-6 py-2.5 bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white font-bold text-xs rounded-xl shadow-md shadow-emerald-600/30 transition-all flex items-center gap-2 cursor-pointer"
          >
            <Check class="w-4 h-4" />
            <span>{{ isEditing ? 'Salvar Alterações no PEI' : 'Cadastrar Estudante' }}</span>
          </button>
        </div>
      </div>
    </div>

    <!-- Modal de Confirmação antes de ir ao GED -->
    <div
      v-if="isGedConfirmModalOpen"
      class="fixed inset-0 bg-stone-900/60 backdrop-blur-sm z-[70] flex items-center justify-center p-4 animate-in fade-in duration-200"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-md w-full p-6 space-y-4">
        <div class="w-12 h-12 rounded-2xl bg-amber-100 text-amber-700 flex items-center justify-center mx-auto">
          <AlertTriangle class="w-6 h-6" />
        </div>
        <div class="text-center space-y-1.5">
          <h3 class="text-base font-black text-stone-900">Salvar antes de ir ao GED?</h3>
          <p class="text-xs text-stone-600 leading-relaxed">
            Para não perder as informações já inseridas sobre o PEI deste estudante, deseja salvar antes de navegar para a Central GED?
          </p>
        </div>
        <div class="flex flex-col sm:flex-row items-center gap-2.5 pt-2">
          <button
            type="button"
            @click="isGedConfirmModalOpen = false"
            class="w-full sm:flex-1 py-2.5 px-4 rounded-xl border border-stone-300 text-stone-700 hover:bg-stone-50 font-bold text-xs transition-colors cursor-pointer text-center"
          >
            CONTINUAR EDITANDO
          </button>
          <button
            type="button"
            @click="saveAndExitToGed"
            class="w-full sm:flex-1 py-2.5 px-4 rounded-xl bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white font-bold text-xs shadow-md shadow-emerald-600/20 transition-all flex items-center justify-center gap-1.5 cursor-pointer text-center"
          >
            <Check class="w-4 h-4" />
            <span>SALVAR E SAIR</span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import {
  UserPlus,
  Sparkles,
  GraduationCap,
  HeartHandshake,
  CheckCircle2,
  ArrowRight,
  UserCheck,
  User,
  X,
  Check,
  FolderArchive,
  ExternalLink,
  FileText,
  Download,
  Plus,
  Trash2,
  AlertTriangle
} from 'lucide-vue-next'
import { useStudents } from '../composables/useStudents'
import { useGed } from '../composables/useGed'
import { turmasApi } from '../services/api'
import { useModalDialog } from '../composables/useModalDialog'

const router = useRouter()
const route = useRoute()

const { students, addStudent, updateStudent, deleteStudent, fetchStudents } = useStudents()
const { getDocumentsByStudent, incrementDownloads } = useGed()
const { alertSuccess, alertDanger, alertWarning, alertInfo, confirmDanger } = useModalDialog()

const filterSpecial = ref('all')
const isModalOpen = ref(false)
const isEditing = ref(false)
const isGedConfirmModalOpen = ref(false)
const currentStudent = ref(null)
const registeredClasses = ref([])

const peiCount = computed(() => students.value.filter(s => s.hasSpecialNeeds).length)

const filteredStudents = computed(() => {
  if (filterSpecial.value === 'pei') {
    return students.value.filter(s => s.hasSpecialNeeds)
  }
  return students.value
})

const studentGedDocuments = computed(() => {
  if (!form.value?.id) return []
  return getDocumentsByStudent(form.value.id)
})

function downloadDoc(doc) {
  incrementDownloads(doc.id)
  alertInfo({
    title: 'Download Iniciado',
    message: `O download de "${doc.title}" (${doc.format}) foi iniciado.`
  })
}

function handleCadastrarDocumento() {
  isGedConfirmModalOpen.value = true
}

async function saveAndExitToGed() {
  await saveStudent(true)
  isGedConfirmModalOpen.value = false
  isModalOpen.value = false
  const targetId = form.value?.id || currentStudent.value?.id
  router.push({ path: '/ged', query: targetId ? { estudanteId: targetId } : {} })
}

async function confirmDeleteStudent(student) {
  if (!student) return
  const confirmed = await confirmDanger({
    title: 'Excluir Estudante',
    message: `Tem certeza que deseja excluir o estudante "${student.name}"?\n\nEsta ação removerá todos os registros de PEI, metas e acompanhamentos associados a este aluno.`,
    confirmText: 'Sim, Excluir Estudante'
  })
  if (!confirmed) return

  try {
    await deleteStudent(student.id || student.numericId)
    if (isModalOpen.value && (currentStudent.value?.id === student.id || currentStudent.value?.numericId === student.numericId)) {
      isModalOpen.value = false
    }
    await fetchStudents()
    await alertSuccess({
      title: 'Estudante Excluído',
      message: `Estudante "${student.name}" excluído com sucesso!`
    })
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Excluir',
      message: err.message || 'Erro de conexão ao excluir estudante.'
    })
  }
}

const barriersText = ref('')
const techText = ref('')

const form = ref({
  id: '',
  name: '',
  initials: 'ES',
  birthDate: '',
  classId: '',
  className: '',
  guardian: '',
  allergies: 'Sem alergias registradas',
  hasSpecialNeeds: false,
  inclusiveProfile: 'Desenvolvimento Típico',
  peiStatus: 'Atualizado',
  lastReview: '',
  peiDetails: {
    cid: '',
    barriers: [],
    assistiveTech: [],
    adaptations: {
      methodology: '',
      evaluation: '',
      accessibility: '',
      socialEmotional: ''
    },
    goals: []
  }
})

function generateInitials(name) {
  if (!name) return 'ES'
  const parts = name.trim().split(/\s+/)
  if (parts.length === 1) return parts[0].slice(0, 2).toUpperCase()
  return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase()
}

function openCreateModal() {
  isEditing.value = false
  currentStudent.value = null
  const defaultClass = registeredClasses.value.length > 0 ? registeredClasses.value[0].id : ''
  form.value = {
    id: '',
    name: '',
    initials: '',
    birthDate: '',
    classId: defaultClass,
    className: '',
    guardian: '',
    allergies: 'Sem alergias registradas',
    hasSpecialNeeds: false,
    inclusiveProfile: 'Desenvolvimento Típico',
    peiStatus: 'Não Aplicável',
    lastReview: '',
    peiDetails: {
      cid: '',
      barriers: [],
      assistiveTech: [],
      adaptations: {
        methodology: '',
        evaluation: '',
        accessibility: '',
        socialEmotional: ''
      },
      goals: []
    }
  }
  barriersText.value = ''
  techText.value = ''
  isModalOpen.value = true
}

function matchClassId(student) {
  if (!student) return registeredClasses.value[0]?.id || ''
  if (!registeredClasses.value || registeredClasses.value.length === 0) return student.classId || ''
  
  if (student.classId) {
    const byId = registeredClasses.value.find(c => c.id === student.classId || String(c.numericId) === String(student.classId))
    if (byId) return byId.id
  }

  const num = student.turmaDbId || (student.classId && !isNaN(student.classId) ? Number(student.classId) : null)
  if (num) {
    const byNum = registeredClasses.value.find(c => c.numericId === Number(num) || c.id === `turma-${num}`)
    if (byNum) return byNum.id
  }

  if (student.className) {
    const byName = registeredClasses.value.find(c => c.name?.toLowerCase().trim() === student.className?.toLowerCase().trim())
    if (byName) return byName.id
  }

  return registeredClasses.value[0]?.id || student.classId || ''
}

function openStudentDetail(student) {
  isEditing.value = true
  currentStudent.value = student
  form.value = JSON.parse(JSON.stringify(student))
  form.value.classId = matchClassId(student)
  if (!form.value.peiDetails) {
    form.value.peiDetails = {
      cid: '',
      barriers: [],
      assistiveTech: [],
      adaptations: {
        methodology: '',
        evaluation: '',
        accessibility: '',
        socialEmotional: ''
      },
      goals: []
    }
  }
  barriersText.value = form.value.peiDetails.barriers?.join('\n') || ''
  techText.value = form.value.peiDetails.assistiveTech?.join('\n') || ''
  isModalOpen.value = true
}

async function saveStudent(silent = false) {
  if (!form.value.name.trim()) {
    await alertWarning({
      title: 'Nome Obrigatório',
      message: 'Por favor, informe o nome do estudante antes de salvar.'
    })
    return false
  }

  if (!form.value.initials) {
    form.value.initials = generateInitials(form.value.name)
  }

  if (form.value.hasSpecialNeeds) {
    if (!form.value.peiDetails) {
      form.value.peiDetails = { cid: '', barriers: [], assistiveTech: [], goals: [], adaptations: null }
    }
    form.value.peiDetails.barriers = barriersText.value.split('\n').filter(l => l.trim())
    form.value.peiDetails.assistiveTech = techText.value.split('\n').filter(l => l.trim())
  } else {
    form.value.inclusiveProfile = 'Desenvolvimento Típico'
    form.value.peiDetails = null
  }

  try {
    if (isEditing.value) {
      const targetId = form.value.id || currentStudent.value?.id
      await updateStudent(targetId, {
        ...form.value,
        isPei: form.value.hasSpecialNeeds,
        peiCid: form.value.peiDetails?.cid || form.value.inclusiveProfile,
        peiBarriers: barriersText.value,
        peiAssistive: techText.value
      })
    } else {
      await addStudent({
        name: form.value.name,
        birthDate: form.value.birthDate || '2015-05-15',
        classId: form.value.classId || (registeredClasses.value[0]?.id || null),
        guardian: form.value.guardian || 'Responsável não informado',
        allergies: form.value.allergies || 'Sem observações',
        isPei: form.value.hasSpecialNeeds,
        inclusiveProfile: form.value.inclusiveProfile,
        peiCid: form.value.peiDetails?.cid || form.value.inclusiveProfile,
        peiBarriers: barriersText.value,
        peiAssistive: techText.value
      })
    }
    if (!silent) {
      isModalOpen.value = false
      await alertSuccess({
        title: isEditing.value ? 'PEI Atualizado' : 'Estudante Cadastrado',
        message: isEditing.value ? 'Dados do estudante e diretrizes do PEI salvos com sucesso!' : 'Novo estudante registrado com sucesso na plataforma!'
      })
    }
    return true
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Salvar',
      message: err.message || 'Erro de conexão ao salvar estudante.'
    })
    return false
  }
}

async function loadClasses() {
  try {
    const list = await turmasApi.list()
    registeredClasses.value = Array.isArray(list) ? list : []
    if (isModalOpen.value && form.value) {
      form.value.classId = matchClassId(currentStudent.value || form.value)
    }
  } catch (err) {
    console.error('Erro ao carregar turmas:', err)
  }
}

function checkRouteStudent() {
  const targetId = route.query.alunoId
  if (targetId && students.value.length > 0) {
    const found = students.value.find(s => s.id === targetId || s.numericId === Number(targetId))
    if (found) {
      openStudentDetail(found)
    }
  }
}

watch(() => route.query.alunoId, () => {
  checkRouteStudent()
})

watch(students, () => {
  checkRouteStudent()
})

onMounted(async () => {
  await Promise.all([
    fetchStudents(),
    loadClasses()
  ])
  checkRouteStudent()
})

defineExpose({
  openCreateModal,
  openStudentDetail
})
</script>
