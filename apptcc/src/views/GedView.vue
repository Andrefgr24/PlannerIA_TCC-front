<template>
  <div class="space-y-6">
    <!-- Feedback Toast -->
    <transition
      enter-active-class="transition duration-300 ease-out"
      enter-from-class="transform -translate-y-4 opacity-0"
      enter-to-class="transform translate-y-0 opacity-100"
      leave-active-class="transition duration-200 ease-in"
      leave-from-class="transform translate-y-0 opacity-100"
      leave-to-class="transform -translate-y-4 opacity-0"
    >
      <div
        v-if="toastMessage"
        class="fixed top-6 right-6 z-50 flex items-center gap-3 px-4 py-3 rounded-2xl bg-stone-900 text-white shadow-2xl border border-stone-700 max-w-md animate-in"
      >
        <div class="w-8 h-8 rounded-xl bg-brand-500 text-white flex items-center justify-center flex-shrink-0">
          <FileCheck class="w-4 h-4" />
        </div>
        <p class="text-xs font-semibold flex-1 leading-snug">{{ toastMessage }}</p>
        <button @click="toastMessage = ''" class="text-stone-400 hover:text-white p-1">
          <X class="w-4 h-4" />
        </button>
      </div>
    </transition>

    <!-- Top Banner & Actions -->
    <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft flex flex-col md:flex-row md:items-center justify-between gap-5">
      <div>
        <div class="flex items-center gap-2.5 flex-wrap">
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Central GED & Repositório de Documentos</h2>
          <span class="text-xs font-bold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-800 border border-brand-200">
            Documentos Vinculados & PEI
          </span>
        </div>
        <p class="text-xs text-pastel-muted mt-1 max-w-2xl">
          Gestão Eletrônica de Documentos: vincule laudos, fichas PEI, pranchas CAA e avaliações adaptadas diretamente a cada estudante, ou compartilhe templates gerais.
        </p>
      </div>

      <div class="flex items-center gap-3 flex-shrink-0">
        <button
          @click="openUploadModal(null)"
          class="flex items-center gap-2 px-4 py-2.5 bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white rounded-xl text-xs font-bold transition-all shadow-md shadow-emerald-600/25 cursor-pointer"
        >
          <UploadCloud class="w-4 h-4" />
          <span>Incluir Documento no GED</span>
        </button>
      </div>
    </div>

    <!-- Metrics Cards -->
    <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
      <div class="p-4 rounded-2xl bg-white border border-pastel-border shadow-soft flex items-center gap-3.5">
        <div class="w-11 h-11 rounded-xl bg-brand-50 text-brand-600 flex items-center justify-center flex-shrink-0">
          <FolderArchive class="w-5 h-5" />
        </div>
        <div>
          <p class="text-[11px] font-bold text-pastel-muted uppercase tracking-wider">Total de Documentos</p>
          <p class="text-xl font-black text-stone-900 mt-0.5">{{ documents.length }}</p>
        </div>
      </div>

      <div class="p-4 rounded-2xl bg-white border border-pastel-border shadow-soft flex items-center gap-3.5">
        <div class="w-11 h-11 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center flex-shrink-0">
          <User class="w-5 h-5" />
        </div>
        <div>
          <p class="text-[11px] font-bold text-pastel-muted uppercase tracking-wider">Vinculados a Alunos</p>
          <p class="text-xl font-black text-stone-900 mt-0.5">{{ studentDocuments.length }}</p>
        </div>
      </div>

      <div class="p-4 rounded-2xl bg-white border border-pastel-border shadow-soft flex items-center gap-3.5">
        <div class="w-11 h-11 rounded-xl bg-blue-50 text-blue-600 flex items-center justify-center flex-shrink-0">
          <Globe class="w-5 h-5" />
        </div>
        <div>
          <p class="text-[11px] font-bold text-pastel-muted uppercase tracking-wider">Modelos Gerais</p>
          <p class="text-xl font-black text-stone-900 mt-0.5">{{ generalDocuments.length }}</p>
        </div>
      </div>

      <div class="p-4 rounded-2xl bg-white border border-pastel-border shadow-soft flex items-center gap-3.5">
        <div class="w-11 h-11 rounded-xl bg-amber-50 text-amber-600 flex items-center justify-center flex-shrink-0">
          <GraduationCap class="w-5 h-5" />
        </div>
        <div>
          <p class="text-[11px] font-bold text-pastel-muted uppercase tracking-wider">Alunos com Docs</p>
          <p class="text-xl font-black text-stone-900 mt-0.5">{{ uniqueStudentsWithDocsCount }}</p>
        </div>
      </div>
    </div>

    <!-- Filter & Search Toolbar -->
    <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
      <div class="flex flex-col md:flex-row gap-3">
        <!-- Search Input -->
        <div class="relative flex-1">
          <Search class="w-4 h-4 text-stone-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
          <input
            v-model="searchQuery"
            type="text"
            placeholder="Buscar por título do documento, nome do estudante, categoria ou tag..."
            class="w-full bg-pastel-surface border border-pastel-border rounded-xl pl-10 pr-3.5 py-2.5 text-xs text-stone-800 placeholder-stone-400 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
          />
          <button
            v-if="searchQuery"
            @click="searchQuery = ''"
            class="absolute right-3 top-1/2 -translate-y-1/2 text-stone-400 hover:text-stone-700"
          >
            <X class="w-3.5 h-3.5" />
          </button>
        </div>

        <!-- Student Selector Filter -->
        <div class="w-full md:w-64">
          <select
            v-model="selectedStudentFilter"
            class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2.5 text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
          >
            <option value="ALL">Todos os Documentos (Gerais e Alunos)</option>
            <option value="ONLY_STUDENTS">Apenas Vinculados a Alunos ({{ studentDocuments.length }})</option>
            <option value="ONLY_GENERAL">Apenas Modelos Gerais ({{ generalDocuments.length }})</option>
            <optgroup label="Filtrar por Aluno Específico">
              <option
                v-for="student in students"
                :key="student.id"
                :value="student.id"
              >
                {{ student.name }} ({{ countDocsForStudent(student.id) }} docs)
              </option>
            </optgroup>
          </select>
        </div>

        <!-- Category Selector Filter -->
        <div class="w-full md:w-56">
          <select
            v-model="selectedCategory"
            class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2.5 text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
          >
            <option value="Todas">Todas as Categorias</option>
            <option value="PEI & Laudos">PEI & Laudos</option>
            <option value="Recursos Visuais & CAA">Recursos Visuais & CAA</option>
            <option value="Avaliações Adaptadas">Avaliações Adaptadas</option>
            <option value="Rotinas e Regulação">Rotinas e Regulação</option>
            <option value="Templates de Sequência Didática">Templates de Sequência</option>
            <option value="Relatórios e Pareceres">Relatórios e Pareceres</option>
          </select>
        </div>
      </div>

      <!-- Quick Student Chips -->
      <div class="pt-3 border-t border-pastel-border/60 flex items-center gap-2 overflow-x-auto pb-1 text-xs">
        <span class="text-[11px] font-bold text-pastel-muted uppercase tracking-wider flex items-center gap-1 flex-shrink-0">
          <Filter class="w-3 h-3" />
          <span>Filtro Rápido:</span>
        </span>

        <button
          @click="selectedStudentFilter = 'ALL'"
          :class="[
            'px-2.5 py-1 rounded-lg text-xs font-bold transition-all flex-shrink-0',
            selectedStudentFilter === 'ALL'
              ? 'bg-brand-500 text-white shadow-xs'
              : 'bg-pastel-surface text-stone-600 hover:bg-stone-100'
          ]"
        >
          Todos ({{ documents.length }})
        </button>

        <button
          v-for="student in studentsWithDocs"
          :key="student.id"
          @click="selectedStudentFilter = student.id"
          :class="[
            'px-2.5 py-1 rounded-lg text-xs font-bold transition-all flex items-center gap-1.5 flex-shrink-0',
            selectedStudentFilter === student.id
              ? 'bg-brand-500 text-white shadow-xs'
              : 'bg-pastel-surface text-stone-700 hover:bg-brand-50 hover:text-brand-700'
          ]"
        >
          <span
            :class="[
              'w-4 h-4 rounded-full text-[9px] flex items-center justify-center font-black',
              selectedStudentFilter === student.id ? 'bg-white/20 text-white' : 'bg-brand-100 text-brand-800'
            ]"
          >
            {{ student.initials }}
          </span>
          <span>{{ student.name.split(' ')[0] }}</span>
          <span class="text-[10px] opacity-75">({{ countDocsForStudent(student.id) }})</span>
        </button>

        <button
          @click="selectedStudentFilter = 'ONLY_GENERAL'"
          :class="[
            'px-2.5 py-1 rounded-lg text-xs font-bold transition-all flex items-center gap-1 flex-shrink-0',
            selectedStudentFilter === 'ONLY_GENERAL'
              ? 'bg-brand-500 text-white shadow-xs'
              : 'bg-pastel-surface text-stone-600 hover:bg-stone-100'
          ]"
        >
          <Globe class="w-3 h-3" />
          <span>Gerais ({{ generalDocuments.length }})</span>
        </button>

        <button
          v-if="selectedStudentFilter !== 'ALL' || selectedCategory !== 'Todas' || searchQuery"
          @click="clearAllFilters"
          class="ml-auto text-[11px] font-bold text-rose-600 hover:text-rose-700 flex items-center gap-1 flex-shrink-0"
        >
          <X class="w-3 h-3" />
          <span>Limpar Filtros</span>
        </button>
      </div>
    </div>

    <!-- Active Filter Feedback -->
    <div
      v-if="activeFilterStudentName"
      class="p-3.5 rounded-xl bg-brand-50 border border-brand-200 flex items-center justify-between text-xs text-brand-900"
    >
      <div class="flex items-center gap-2">
        <User class="w-4 h-4 text-brand-600" />
        <span>Exibindo documentos vinculados a: <strong>{{ activeFilterStudentName }}</strong></span>
      </div>
      <button
        @click="openUploadModal(selectedStudentFilter)"
        class="text-xs font-bold text-emerald-700 bg-emerald-100/70 hover:bg-emerald-100 border border-emerald-200 px-2.5 py-1 rounded-lg flex items-center gap-1 transition-colors cursor-pointer"
      >
        <Plus class="w-3.5 h-3.5" />
        <span>Novo documento para este aluno</span>
      </button>
    </div>

    <!-- Documents Grid -->
    <div v-if="filteredDocuments.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
      <div
        v-for="item in filteredDocuments"
        :key="item.id"
        class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft hover:shadow-soft-hover hover:border-brand-300 transition-all flex flex-col justify-between group relative"
      >
        <div>
          <!-- Top Tag & Downloads -->
          <div class="flex items-center justify-between gap-2 mb-3">
            <span
              :class="[
                'text-[10px] font-black uppercase tracking-wider px-2 py-0.5 rounded border',
                getCategoryBadgeClasses(item.category)
              ]"
            >
              {{ item.category }}
            </span>
            <span class="text-xs font-semibold text-pastel-muted flex items-center gap-1">
              <Download class="w-3.5 h-3.5 text-stone-400" />
              <span>{{ item.downloads }}</span>
            </span>
          </div>

          <!-- Student Linked Box (PROMINENTE) -->
          <div
            v-if="item.studentId"
            class="mb-3.5 p-2.5 rounded-xl bg-pastel-surface/80 border border-brand-200/80 hover:bg-brand-50/50 transition-colors flex items-center justify-between gap-2.5 cursor-pointer"
            @click="selectedStudentFilter = item.studentId"
            title="Clique para filtrar apenas os documentos deste estudante"
          >
            <div class="flex items-center gap-2.5 min-w-0">
              <div class="w-8 h-8 rounded-xl bg-gradient-to-br from-brand-100 to-amber-100 border border-brand-300 flex items-center justify-center text-brand-900 font-black text-xs flex-shrink-0">
                {{ item.studentInitials || 'AL' }}
              </div>
              <div class="min-w-0 flex-1">
                <div class="flex items-center gap-1.5">
                  <span class="text-[9px] font-extrabold uppercase px-1.5 py-0.2 rounded bg-brand-100 text-brand-800">
                    Aluno Vinculado
                  </span>
                </div>
                <h4 class="text-xs font-extrabold text-stone-900 truncate mt-0.5">
                  {{ item.studentName }}
                </h4>
                <p class="text-[10.5px] text-pastel-muted truncate">
                  {{ item.studentClass || '5º Ano' }}
                </p>
              </div>
            </div>
            <span
              v-if="item.studentProfile"
              class="text-[9.5px] font-bold px-1.5 py-0.5 rounded bg-amber-50 text-amber-800 border border-amber-200 flex-shrink-0 max-w-[90px] truncate"
              :title="item.studentProfile"
            >
              {{ item.studentProfile.split('-')[0] }}
            </span>
          </div>

          <!-- General Template Badge (if not linked to student) -->
          <div
            v-else
            class="mb-3.5 p-2 rounded-xl bg-stone-50 border border-stone-200 flex items-center gap-2 text-stone-600"
          >
            <Globe class="w-3.5 h-3.5 text-stone-400 flex-shrink-0" />
            <span class="text-[11px] font-semibold">Modelo Institucional Geral (Sem aluno vinculado)</span>
          </div>

          <!-- Document Title -->
          <h3 class="font-bold text-sm text-stone-900 group-hover:text-brand-700 transition-colors mb-2 leading-snug">
            {{ item.title }}
          </h3>

          <!-- Details & Tags -->
          <div class="flex flex-wrap items-center gap-1.5 text-xs text-stone-500 pt-2 border-t border-stone-100">
            <span class="px-2 py-0.5 rounded bg-stone-100 text-[10px] font-semibold text-stone-700">
              {{ item.format }}
            </span>
            <span v-if="item.fileSize" class="text-[10px] text-stone-400">
              {{ item.fileSize }}
            </span>
            <span>&bull;</span>
            <span class="text-[11px] font-semibold text-brand-700 truncate max-w-[140px]" :title="item.tag">
              {{ item.tag }}
            </span>
          </div>
        </div>

        <!-- Footer Actions -->
        <div class="mt-4 pt-3 border-t border-stone-100 flex items-center justify-between gap-2">
          <div class="flex items-center gap-2">
            <button
              @click="previewItem(item)"
              class="text-xs font-bold text-stone-600 hover:text-stone-900 flex items-center gap-1 px-2 py-1.5 rounded-lg hover:bg-stone-100 transition-colors"
            >
              <Eye class="w-3.5 h-3.5 text-stone-500" />
              <span>Visualizar</span>
            </button>
            <button
              @click="confirmDelete(item)"
              class="text-rose-500 hover:text-rose-700 p-1.5 rounded-lg bg-rose-50/60 hover:bg-rose-100 transition-colors border border-rose-200/50 cursor-pointer"
              title="Remover documento"
            >
              <Trash2 class="w-3.5 h-3.5" />
            </button>
          </div>

          <button
            @click="downloadItem(item)"
            class="px-3 py-1.5 bg-brand-50 hover:bg-brand-500 hover:text-white text-brand-700 rounded-lg text-xs font-bold transition-all flex items-center gap-1 shadow-xs cursor-pointer"
          >
            <Download class="w-3.5 h-3.5" />
            <span>Baixar</span>
          </button>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div
      v-else
      class="bg-white rounded-2xl border border-pastel-border p-12 text-center shadow-soft space-y-4"
    >
      <div class="w-14 h-14 rounded-2xl bg-brand-50 text-brand-500 flex items-center justify-center mx-auto">
        <FolderArchive class="w-7 h-7" />
      </div>
      <div>
        <h3 class="text-base font-extrabold text-stone-900">Nenhum documento encontrado</h3>
        <p class="text-xs text-pastel-muted mt-1 max-w-md mx-auto">
          Não foram encontrados documentos com os filtros aplicados. Tente ajustar os termos de busca ou inclua um novo documento vinculado a um estudante.
        </p>
      </div>
      <div class="flex items-center justify-center gap-3 pt-2">
        <button
          @click="clearAllFilters"
          class="px-4 py-2 rounded-xl border border-pastel-border text-xs font-bold text-stone-600 hover:bg-stone-50"
        >
          Limpar Filtros
        </button>
        <button
          @click="openUploadModal(null)"
          class="px-4 py-2 rounded-xl bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold shadow-md shadow-brand-500/20"
        >
          Incluir Documento
        </button>
      </div>
    </div>

    <!-- MODAL: Incluir Documento no GED -->
    <div
      v-if="isUploadModalOpen"
      class="fixed inset-0 bg-stone-900/50 backdrop-blur-xs z-50 flex items-center justify-center p-4 overflow-y-auto"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-2xl w-full max-h-[92vh] flex flex-col overflow-hidden animate-in fade-in zoom-in-95 duration-200">
        <!-- Modal Header -->
        <div class="p-5 bg-gradient-to-r from-brand-50 via-amber-50 to-pastel-sand border-b border-pastel-border flex items-center justify-between flex-shrink-0">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-2xl bg-brand-500 flex items-center justify-center text-white shadow-md shadow-brand-500/20">
              <UploadCloud class="w-5 h-5" />
            </div>
            <div>
              <h3 class="text-base font-extrabold text-stone-900">Incluir Documento no GED</h3>
              <p class="text-xs text-pastel-muted">Faça o upload e vincule o arquivo ao histórico do estudante</p>
            </div>
          </div>
          <button
            @click="isUploadModalOpen = false"
            class="p-2 rounded-xl text-stone-400 hover:text-stone-700 hover:bg-white/80 transition-colors"
          >
            <X class="w-5 h-5" />
          </button>
        </div>

        <!-- Modal Body / Form -->
        <form @submit.prevent="submitUpload" class="p-6 overflow-y-auto space-y-5 flex-1">
          <!-- SEÇÃO 1: Vínculo com Estudante (DESTAQUE) -->
          <div class="p-4 rounded-2xl bg-brand-50/60 border border-brand-200 space-y-3">
            <div class="flex items-center justify-between">
              <label class="text-xs font-extrabold uppercase tracking-wider text-brand-950 flex items-center gap-2">
                <User class="w-4 h-4 text-brand-600" />
                <span>Vínculo do Documento *</span>
              </label>
              <div class="flex items-center gap-2">
                <label class="inline-flex items-center gap-1.5 text-xs font-bold text-stone-700 cursor-pointer">
                  <input
                    type="radio"
                    :value="true"
                    v-model="uploadForm.linkToStudent"
                    class="accent-brand-600"
                  />
                  <span>Vincular a Estudante</span>
                </label>
                <label class="inline-flex items-center gap-1.5 text-xs font-bold text-stone-500 cursor-pointer ml-2">
                  <input
                    type="radio"
                    :value="false"
                    v-model="uploadForm.linkToStudent"
                    class="accent-brand-600"
                  />
                  <span>Documento Geral</span>
                </label>
              </div>
            </div>

            <!-- Seleção de Aluno -->
            <div v-if="uploadForm.linkToStudent" class="space-y-2">
              <select
                v-model="uploadForm.studentId"
                @change="onStudentSelectChange"
                required
                class="w-full bg-white border border-brand-300 rounded-xl px-3.5 py-2.5 text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
              >
                <option value="" disabled>Selecione o estudante que receberá este documento...</option>
                <option
                  v-for="s in students"
                  :key="s.id"
                  :value="s.id"
                >
                  {{ s.name }} — {{ s.className }} ({{ s.inclusiveProfile }})
                </option>
              </select>

              <!-- Card de confirmação do aluno selecionado -->
              <div
                v-if="selectedStudentDetails"
                class="p-3 bg-white rounded-xl border border-brand-200 flex items-center justify-between gap-3 text-xs"
              >
                <div class="flex items-center gap-2.5">
                  <div class="w-9 h-9 rounded-xl bg-brand-100 text-brand-800 font-extrabold flex items-center justify-center text-xs">
                    {{ selectedStudentDetails.initials }}
                  </div>
                  <div>
                    <h5 class="font-extrabold text-stone-900">{{ selectedStudentDetails.name }}</h5>
                    <p class="text-[11px] text-pastel-muted">
                      {{ selectedStudentDetails.className }} &bull;
                      <span class="text-brand-700 font-semibold">{{ selectedStudentDetails.inclusiveProfile }}</span>
                    </p>
                  </div>
                </div>
                <span
                  v-if="selectedStudentDetails.hasSpecialNeeds"
                  class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-emerald-50 text-emerald-700 border border-emerald-200"
                >
                  PEI Ativo
                </span>
              </div>
            </div>

            <div v-else class="text-[11px] text-stone-500 italic">
              Este documento será catalogado como modelo geral/institucional e estará acessível em todas as turmas.
            </div>
          </div>

          <!-- SEÇÃO 2: Dados do Documento -->
          <div class="space-y-4">
            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Título do Documento *
              </label>
              <input
                v-model="uploadForm.title"
                required
                type="text"
                placeholder="Ex: Laudo Neuropsicológico 2026, Prancha de Comunicação CAA, Prova Adaptada..."
                class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2.5 text-xs text-stone-800 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20"
              />
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  Categoria *
                </label>
                <select
                  v-model="uploadForm.category"
                  required
                  class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2.5 text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                >
                  <option value="PEI & Laudos">PEI & Laudos Clínicos</option>
                  <option value="Recursos Visuais & CAA">Recursos Visuais & CAA</option>
                  <option value="Avaliações Adaptadas">Avaliações Adaptadas</option>
                  <option value="Rotinas e Regulação">Rotinas e Regulação</option>
                  <option value="Templates de Sequência Didática">Templates Didáticos</option>
                  <option value="Relatórios e Pareceres">Relatórios e Pareceres</option>
                  <option value="Outros Recursos Acessíveis">Outros Recursos</option>
                </select>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  Formato do Arquivo *
                </label>
                <select
                  v-model="uploadForm.format"
                  required
                  class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2.5 text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                >
                  <option value="PDF Acessível">PDF Acessível (.pdf)</option>
                  <option value="Docx / Word">Docx / Word Editável (.docx)</option>
                  <option value="Planilha & Form">Planilha / Formulário (.xlsx)</option>
                  <option value="Imagem / Prancha">Imagem / SVG (.png, .svg)</option>
                  <option value="Kit Imprimível + Digital">Kit Imprimível + Digital</option>
                </select>
              </div>
            </div>

            <div>
              <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                Tag de Inclusão / DUA
              </label>
              <input
                v-model="uploadForm.tag"
                type="text"
                placeholder="Ex: TEA Nível 1, Baixa Visão, TDAH, BNCC Alinhado..."
                class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2.5 text-xs text-stone-800 focus:outline-none focus:border-brand-500"
              />
              <p class="text-[10.5px] text-pastel-muted mt-0.5">
                Preenchido automaticamente com base no perfil inclusivo do estudante selecionado.
              </p>
            </div>
          </div>

          <!-- SEÇÃO 3: Upload do Arquivo -->
          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Arquivo Digital
            </label>
            <div
              @dragover.prevent="isDragging = true"
              @dragleave.prevent="isDragging = false"
              @drop.prevent="handleFileDrop"
              :class="[
                'border-2 border-dashed rounded-2xl p-5 text-center transition-all cursor-pointer flex flex-col items-center justify-center gap-2',
                isDragging ? 'border-brand-500 bg-brand-50/70' : 'border-pastel-border bg-pastel-surface/40 hover:border-brand-300'
              ]"
            >
              <input
                ref="fileInputRef"
                type="file"
                class="hidden"
                accept=".pdf,.docx,.xlsx,.doc,.png,.jpg,.jpeg,.svg,.zip"
                @change="handleFileSelect"
              />
              <div class="w-10 h-10 rounded-xl bg-brand-100 text-brand-600 flex items-center justify-center">
                <FileText class="w-5 h-5" />
              </div>

              <div v-if="uploadForm.selectedFileName">
                <p class="text-xs font-bold text-brand-900">{{ uploadForm.selectedFileName }}</p>
                <p class="text-[10.5px] text-stone-500">{{ uploadForm.selectedFileSize }} &bull; Pronto para inclusão</p>
                <button
                  type="button"
                  @click="removeSelectedFile"
                  class="mt-1 text-[11px] font-bold text-rose-600 hover:underline"
                >
                  Trocar arquivo
                </button>
              </div>

              <div v-else>
                <p class="text-xs font-bold text-stone-700">
                  Arraste o arquivo ou
                  <span
                    @click="$refs.fileInputRef.click()"
                    class="text-brand-600 underline cursor-pointer hover:text-brand-700"
                  >
                    clique para procurar
                  </span>
                </p>
                <p class="text-[10.5px] text-pastel-muted mt-0.5">
                  Formatos aceitos: PDF, DOCX, XLSX, PNG, SVG (até 25MB)
                </p>
              </div>
            </div>
          </div>

          <!-- SEÇÃO 4: Diretrizes de Aplicação -->
          <div>
            <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
              Diretrizes de Aplicação / Observações
            </label>
            <textarea
              v-model="uploadForm.guidelines"
              rows="3"
              placeholder="Descreva instruções sobre como utilizar este documento com o estudante, recomendações de adaptação ou notas do mediador..."
              class="w-full bg-pastel-surface border border-pastel-border rounded-xl px-3.5 py-2 text-xs text-stone-800 focus:outline-none focus:border-brand-500"
            ></textarea>
          </div>

          <!-- Modal Footer Actions -->
          <div class="pt-4 border-t border-pastel-border flex items-center justify-end gap-3">
            <button
              type="button"
              @click="isUploadModalOpen = false"
              class="px-4 py-2.5 rounded-xl border border-pastel-border text-xs font-bold text-stone-600 hover:bg-stone-50 transition-colors"
            >
              Cancelar
            </button>
            <button
              type="submit"
              :disabled="uploadForm.linkToStudent && !uploadForm.studentId"
              class="px-5 py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 active:scale-95 disabled:opacity-50 disabled:cursor-not-allowed text-white text-xs font-bold shadow-md shadow-emerald-600/20 transition-all flex items-center gap-2 cursor-pointer"
            >
              <Check class="w-4 h-4" />
              <span>Salvar e Vincular no GED</span>
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- MODAL: Visualizar Detalhes do Documento -->
    <div
      v-if="activePreview"
      class="fixed inset-0 bg-stone-900/50 backdrop-blur-xs z-50 flex items-center justify-center p-4 overflow-y-auto"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-lg w-full p-6 space-y-5 animate-in fade-in zoom-in-95 duration-200">
        <!-- Header -->
        <div class="flex items-center justify-between border-b border-pastel-border/70 pb-3">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-2xl bg-brand-100 text-brand-700 flex items-center justify-center">
              <FileText class="w-5 h-5" />
            </div>
            <div>
              <h3 class="text-sm font-black text-stone-900">{{ activePreview.title }}</h3>
              <p class="text-xs text-pastel-muted">{{ activePreview.category }} &bull; {{ activePreview.format }}</p>
            </div>
          </div>
          <button @click="activePreview = null" class="p-1.5 rounded-xl text-stone-400 hover:text-stone-700 hover:bg-stone-100">
            <X class="w-4 h-4" />
          </button>
        </div>

        <!-- Student Linked Info (if any) -->
        <div
          v-if="activePreview.studentId"
          class="p-4 bg-pastel-peach/30 rounded-2xl border border-brand-200 space-y-2"
        >
          <div class="flex items-center justify-between">
            <span class="text-[10px] font-black uppercase text-brand-800 tracking-wider">
              Estudante Vinculado ao Documento
            </span>
            <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-brand-100 text-brand-800">
              {{ activePreview.studentClass }}
            </span>
          </div>

          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-gradient-to-br from-brand-200 to-amber-200 text-brand-900 font-black text-sm flex items-center justify-center shadow-xs">
              {{ activePreview.studentInitials || 'AL' }}
            </div>
            <div>
              <p class="text-xs font-black text-stone-900">{{ activePreview.studentName }}</p>
              <p class="text-[11px] text-brand-800 font-semibold mt-0.5">
                {{ activePreview.studentProfile || 'Plano de Educação Individualizada' }}
              </p>
            </div>
          </div>
        </div>

        <div v-else class="p-3 bg-stone-50 rounded-xl border border-stone-200 flex items-center gap-2 text-stone-600 text-xs">
          <Globe class="w-4 h-4 text-stone-400" />
          <span>Modelo de uso geral / institucional compartilhado.</span>
        </div>

        <!-- Document Details -->
        <div class="p-4 bg-pastel-surface rounded-2xl border border-pastel-border text-xs text-stone-700 space-y-2.5">
          <div>
            <p class="font-extrabold text-stone-900">Diretrizes de Aplicação & Uso:</p>
            <p class="text-stone-600 leading-relaxed mt-1">
              {{ activePreview.guidelines || 'Este arquivo foi estruturado em consonância com o Desenho Universal para a Aprendizagem (DUA) e a BNCC.' }}
            </p>
          </div>

          <div class="pt-2 border-t border-stone-200/80 flex items-center justify-between text-[11px]">
            <span class="text-stone-500">Tag Inclusiva:</span>
            <span class="font-bold text-brand-700">{{ activePreview.tag }}</span>
          </div>

          <div class="flex items-center justify-between text-[11px] text-stone-500">
            <span>Tamanho do Arquivo:</span>
            <span class="font-semibold text-stone-700">{{ activePreview.fileSize || '1.8 MB' }}</span>
          </div>

          <div class="flex items-center justify-between text-[11px] text-stone-500">
            <span>Data de Upload:</span>
            <span class="font-semibold text-stone-700">{{ activePreview.createdAt || '2026-02-15' }}</span>
          </div>

          <div class="flex items-center justify-between text-[11px] text-stone-500">
            <span>Total de Downloads:</span>
            <span class="font-semibold text-stone-700">{{ activePreview.downloads }} acessos</span>
          </div>
        </div>

        <!-- Footer Actions -->
        <div class="flex items-center justify-between gap-2 pt-2 border-t border-pastel-border/60">
          <button
            @click="confirmDelete(activePreview); activePreview = null"
            class="px-3.5 py-2 text-xs font-bold text-rose-700 bg-rose-50 hover:bg-rose-100 border border-rose-200 rounded-xl flex items-center gap-1.5 transition-colors cursor-pointer"
            title="Excluir este documento do repositório"
          >
            <Trash2 class="w-4 h-4" />
            <span>Excluir Documento</span>
          </button>
          <div class="flex items-center gap-2">
            <button
              @click="activePreview = null"
              class="px-4 py-2 text-xs font-bold text-stone-600 hover:text-stone-900 rounded-xl cursor-pointer"
            >
              Fechar
            </button>
            <button
              @click="downloadItem(activePreview); activePreview = null"
              class="px-5 py-2.5 bg-brand-500 hover:bg-brand-600 active:scale-95 text-white font-bold text-xs rounded-xl shadow-md shadow-brand-500/20 flex items-center gap-2 cursor-pointer"
            >
              <Download class="w-4 h-4" />
              <span>Baixar Arquivo</span>
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import {
  UploadCloud,
  Download,
  Eye,
  FileText,
  X,
  Check,
  Search,
  Filter,
  User,
  GraduationCap,
  Sparkles,
  Plus,
  Trash2,
  FolderArchive,
  Globe,
  FileCheck
} from 'lucide-vue-next'
import { useGed } from '../composables/useGed'
import { useStudents } from '../composables/useStudents'
import { useModalDialog } from '../composables/useModalDialog'

const { alertSuccess, alertDanger, alertWarning, confirmDanger } = useModalDialog()

const {
  documents,
  studentDocuments,
  generalDocuments,
  uniqueStudentsWithDocsCount,
  addDocument,
  removeDocument,
  incrementDownloads
} = useGed()

const { students, getStudentById } = useStudents()

// State
const searchQuery = ref('')
const selectedStudentFilter = ref('ALL') // 'ALL', 'ONLY_STUDENTS', 'ONLY_GENERAL', or student.id
const selectedCategory = ref('Todas')
const activePreview = ref(null)
const isUploadModalOpen = ref(false)
const toastMessage = ref('')
const isDragging = ref(false)
const fileInputRef = ref(null)
const selectedFileRaw = ref(null)

// Form state for document upload
const uploadForm = ref({
  linkToStudent: true,
  studentId: '',
  title: '',
  category: 'PEI & Laudos',
  format: 'PDF Acessível',
  tag: '',
  selectedFileName: '',
  selectedFileSize: '',
  guidelines: ''
})

// Students who have at least one document
const studentsWithDocs = computed(() => {
  const idsWithDocs = new Set(
    documents.value
      .filter(d => Boolean(d.studentId))
      .map(d => d.studentId)
  )
  return students.value.filter(s => idsWithDocs.has(s.id))
})

// Count documents for a given student
function countDocsForStudent(studentId) {
  return documents.value.filter(d => d.studentId === studentId).length
}

// Active student filter name for banner
const activeFilterStudentName = computed(() => {
  if (['ALL', 'ONLY_STUDENTS', 'ONLY_GENERAL'].includes(selectedStudentFilter.value)) {
    return null
  }
  const s = getStudentById(selectedStudentFilter.value)
  return s ? s.name : null
})

// Selected student in the upload modal
const selectedStudentDetails = computed(() => {
  if (!uploadForm.value.studentId) return null
  return getStudentById(uploadForm.value.studentId)
})

// Filtered Documents
const filteredDocuments = computed(() => {
  return documents.value.filter(item => {
    // 1. Student filter
    if (selectedStudentFilter.value === 'ONLY_STUDENTS' && !item.studentId) return false
    if (selectedStudentFilter.value === 'ONLY_GENERAL' && item.studentId) return false
    if (
      !['ALL', 'ONLY_STUDENTS', 'ONLY_GENERAL'].includes(selectedStudentFilter.value) &&
      item.studentId !== selectedStudentFilter.value
    ) {
      return false
    }

    // 2. Category filter
    if (selectedCategory.value !== 'Todas' && item.category !== selectedCategory.value) {
      return false
    }

    // 3. Search query
    if (searchQuery.value.trim()) {
      const q = searchQuery.value.toLowerCase()
      const matchTitle = item.title?.toLowerCase().includes(q)
      const matchCategory = item.category?.toLowerCase().includes(q)
      const matchTag = item.tag?.toLowerCase().includes(q)
      const matchStudent = item.studentName?.toLowerCase().includes(q)
      const matchFormat = item.format?.toLowerCase().includes(q)
      return matchTitle || matchCategory || matchTag || matchStudent || matchFormat
    }

    return true
  })
})

function clearAllFilters() {
  searchQuery.value = ''
  selectedStudentFilter.value = 'ALL'
  selectedCategory.value = 'Todas'
}

function getCategoryBadgeClasses(category) {
  switch (category) {
    case 'PEI & Laudos':
      return 'bg-blue-50 text-blue-800 border-blue-200'
    case 'Recursos Visuais & CAA':
      return 'bg-purple-50 text-purple-800 border-purple-200'
    case 'Avaliações Adaptadas':
      return 'bg-amber-50 text-amber-800 border-amber-200'
    case 'Rotinas e Regulação':
      return 'bg-emerald-50 text-emerald-800 border-emerald-200'
    case 'Templates de Sequência Didática':
      return 'bg-brand-50 text-brand-800 border-brand-200'
    case 'Relatórios e Pareceres':
      return 'bg-indigo-50 text-indigo-800 border-indigo-200'
    default:
      return 'bg-stone-50 text-stone-700 border-stone-200'
  }
}

function openUploadModal(preselectedStudentId = null) {
  const defaultStudentId = preselectedStudentId || (students.value.length > 0 ? students.value[0].id : '')
  uploadForm.value = {
    linkToStudent: true,
    studentId: defaultStudentId,
    title: '',
    category: 'PEI & Laudos',
    format: 'PDF Acessível',
    tag: '',
    selectedFileName: '',
    selectedFileSize: '',
    guidelines: ''
  }

  // Prepopulate tag if student is selected
  if (defaultStudentId) {
    const student = getStudentById(defaultStudentId)
    if (student) {
      uploadForm.value.tag = student.inclusiveProfile || 'PEI & DUA'
    }
  }

  isUploadModalOpen.value = true
}

function onStudentSelectChange() {
  if (uploadForm.value.studentId) {
    const student = getStudentById(uploadForm.value.studentId)
    if (student && student.inclusiveProfile) {
      uploadForm.value.tag = student.inclusiveProfile
    }
  }
}

function handleFileSelect(e) {
  const file = e.target.files?.[0]
  if (file) {
    selectedFileRaw.value = file
    uploadForm.value.selectedFileName = file.name
    uploadForm.value.selectedFileSize = `${(file.size / (1024 * 1024)).toFixed(1)} MB`
    if (!uploadForm.value.title) {
      uploadForm.value.title = file.name.replace(/\.[^/.]+$/, '').replace(/[-_]/g, ' ')
    }
  }
}

function handleFileDrop(e) {
  isDragging.value = false
  const file = e.dataTransfer?.files?.[0]
  if (file) {
    selectedFileRaw.value = file
    uploadForm.value.selectedFileName = file.name
    uploadForm.value.selectedFileSize = `${(file.size / (1024 * 1024)).toFixed(1)} MB`
    if (!uploadForm.value.title) {
      uploadForm.value.title = file.name.replace(/\.[^/.]+$/, '').replace(/[-_]/g, ' ')
    }
  }
}

function removeSelectedFile() {
  selectedFileRaw.value = null
  uploadForm.value.selectedFileName = ''
  uploadForm.value.selectedFileSize = ''
  if (fileInputRef.value) fileInputRef.value.value = ''
}

async function submitUpload() {
  if (!uploadForm.value.title.trim()) {
    await alertWarning({
      title: 'Título Obrigatório',
      message: 'Por favor, informe o título do documento para cadastrá-lo no repositório GED.'
    })
    return
  }

  try {
    let studentData = null
    if (uploadForm.value.linkToStudent && uploadForm.value.studentId) {
      const student = getStudentById(uploadForm.value.studentId)
      if (student) {
        studentData = {
          studentId: student.id,
          studentName: student.name,
          studentClass: student.className,
          studentInitials: student.initials,
          studentProfile: student.inclusiveProfile
        }
      }
    }

    const payload = {
      title: uploadForm.value.title,
      category: uploadForm.value.category,
      format: uploadForm.value.format,
      tag: uploadForm.value.tag || 'Inclusão & DUA',
      guidelines: uploadForm.value.guidelines,
      studentId: (uploadForm.value.linkToStudent && uploadForm.value.studentId) ? uploadForm.value.studentId : null
    }

    const newDoc = await addDocument(payload, selectedFileRaw.value)

    isUploadModalOpen.value = false
    selectedFileRaw.value = null

    // Feedback modal and toast
    const successMsg = (studentData || newDoc?.studentName)
      ? `Documento "${newDoc?.title || uploadForm.value.title}" vinculado com sucesso ao estudante ${studentData?.studentName || newDoc?.studentName}!`
      : `Documento "${newDoc?.title || uploadForm.value.title}" adicionado como modelo institucional!`

    toastMessage.value = successMsg
    setTimeout(() => {
      toastMessage.value = ''
    }, 4000)

    await alertSuccess({
      title: 'Documento Gravado no GED',
      message: successMsg
    })
  } catch (err) {
    console.error('Erro no upload do documento:', err)
    await alertDanger({
      title: 'Erro no Upload',
      message: 'Erro ao enviar documento: ' + (err.message || 'Verifique sua conexão e tente novamente.')
    })
  }
}

function previewItem(item) {
  activePreview.value = item
}

async function downloadItem(item) {
  try {
    await incrementDownloads(item.id)
    toastMessage.value = `Download concluído: ${item.title} (${item.format})`
    setTimeout(() => {
      toastMessage.value = ''
    }, 3500)

    if (item.urlArquivo) {
      const baseUrl = (import.meta.env.VITE_API_URL || 'http://localhost:3000/api/v1').replace(/\/api\/v1\/?$/, '')
      const fullUrl = item.urlArquivo.startsWith('http') 
        ? item.urlArquivo 
        : `${baseUrl}${item.urlArquivo.startsWith('/') ? '' : '/'}${item.urlArquivo}`
      window.open(fullUrl, '_blank')
    }
  } catch (err) {
    console.error('Erro ao baixar documento:', err)
  }
}

async function confirmDelete(item) {
  if (!item) return
  const confirmMsg = item.studentName
    ? `Deseja realmente remover o documento "${item.title}" vinculado a ${item.studentName}?\n\nEsta ação removerá o arquivo permanentemente do sistema.`
    : `Deseja realmente remover o documento geral "${item.title}"?\n\nEsta ação removerá o arquivo permanentemente do sistema.`

  const confirmed = await confirmDanger({
    title: 'Excluir Documento',
    message: confirmMsg,
    confirmText: 'Sim, Excluir Documento'
  })

  if (confirmed) {
    try {
      await removeDocument(item.id)
      toastMessage.value = `Documento "${item.title}" removido do GED.`
      setTimeout(() => {
        toastMessage.value = ''
      }, 3000)

      await alertSuccess({
        title: 'Documento Removido',
        message: `O documento "${item.title}" foi excluído com sucesso do GED.`
      })
    } catch (err) {
      console.error('Erro ao remover documento:', err)
      await alertDanger({
        title: 'Erro ao Excluir',
        message: 'Erro ao remover documento: ' + (err.message || 'Tente novamente.')
      })
    }
  }
}
</script>
