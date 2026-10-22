<template>
  <div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 bg-white p-5 rounded-2xl border border-pastel-border shadow-soft">
      <div>
        <div class="flex items-center gap-2">
          <h2 class="text-xl font-black text-stone-900 tracking-tight">Estúdio de Planejamento Pedagógico</h2>
          <span class="text-xs font-bold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-700">
            5 Tipos Oficiais &bull; DUA & BNCC
          </span>
        </div>
        <p class="text-xs text-pastel-muted mt-0.5">
          Construa planejamentos estruturados com campos únicos para cada nível de recorte pedagógico e consulte modelos na Central GED.
        </p>
      </div>

      <div class="flex items-center gap-1.5 p-1 bg-pastel-surface rounded-xl border border-pastel-border flex-shrink-0">
        <button
          @click="activeTab = 'tipos'"
          :class="[
            'px-3.5 py-2 rounded-lg text-xs font-bold transition-all flex items-center gap-2',
            activeTab === 'tipos'
              ? 'bg-white text-brand-700 shadow-sm'
              : 'text-stone-600 hover:text-brand-600'
          ]"
        >
          <Layers class="w-4 h-4" />
          <span>Tipos de Planejamento</span>
        </button>
        <button
          @click="activeTab = 'ged'"
          :class="[
            'px-3.5 py-2 rounded-lg text-xs font-bold transition-all flex items-center gap-2',
            activeTab === 'ged'
              ? 'bg-white text-brand-700 shadow-sm'
              : 'text-stone-600 hover:text-brand-600'
          ]"
        >
          <FolderArchive class="w-4 h-4" />
          <span>Modelos & GED</span>
        </button>
      </div>
    </div>

    <div v-if="activeTab === 'tipos'" class="space-y-6">
      <!-- PERGUNTA INICIAL DA JESS: ESCOLHA DOS 2 FLUXOS DE PLANEJAMENTO -->
      <div class="bg-gradient-to-r from-brand-600 via-brand-500 to-amber-500 p-6 rounded-3xl text-white shadow-soft space-y-5">
        <div class="flex flex-col md:flex-row md:items-center justify-between gap-4">
          <div class="flex items-center gap-4">
            <JessAvatar2D size="lg" badge />
            <div>
              <span class="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full bg-white/20 text-[10.5px] font-black uppercase tracking-wider">
                <Sparkles class="w-3.5 h-3.5 text-amber-200" />
                <span>Copiloto JESS &bull; Assistente de Planejamento</span>
              </span>
              <h3 class="text-xl sm:text-2xl font-black tracking-tight mt-1">
                Olá, como gostaria de efetuar seu planejamento?
              </h3>
              <p class="text-xs text-amber-100 mt-0.5">
                Escolha importar um modelo existente (.PDF ou .DOCX) com leitura automática da IA ou iniciar um planejamento do zero no padrão da Bússola.
              </p>
            </div>
          </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <!-- Fluxo 1: A partir de um modelo (PDF ou Docx) -->
          <button
            type="button"
            @click="choosePlanningFlow('modelo')"
            :class="[
              'p-5 rounded-2xl text-left transition-all border-2 flex items-start gap-4 cursor-pointer group',
              planningFlow === 'modelo'
                ? 'bg-white text-stone-900 border-white shadow-xl ring-4 ring-white/30'
                : 'bg-white/15 hover:bg-white/25 text-white border-white/30'
            ]"
          >
            <div
              :class="[
                'w-12 h-12 rounded-2xl flex items-center justify-center flex-shrink-0 transition-transform group-hover:scale-105',
                planningFlow === 'modelo' ? 'bg-brand-100 text-brand-700' : 'bg-white/20 text-white'
              ]"
            >
              <UploadCloud class="w-6 h-6" />
            </div>
            <div class="space-y-1">
              <div class="flex items-center gap-2">
                <span class="font-black text-sm">1. A partir de um modelo (PDF ou Docx)</span>
                <span
                  v-if="planningFlow === 'modelo'"
                  class="text-[10px] font-extrabold px-2 py-0.5 rounded-full bg-brand-500 text-white"
                >
                  Fluxo Ativo
                </span>
              </div>
              <p :class="['text-xs leading-relaxed', planningFlow === 'modelo' ? 'text-stone-600' : 'text-amber-100']">
                A JESS lê seu documento (.PDF ou .DOCX), identifica automaticamente <strong>Tipo, Atividades, Datas e Códigos BNCC</strong> e abre o editor preenchido para ajustes e adaptação PEI.
              </p>
            </div>
          </button>

          <!-- Fluxo 2: Do zero (seguindo o padrão da plataforma) -->
          <button
            type="button"
            @click="choosePlanningFlow('zero')"
            :class="[
              'p-5 rounded-2xl text-left transition-all border-2 flex items-start gap-4 cursor-pointer group',
              planningFlow === 'zero'
                ? 'bg-white text-stone-900 border-white shadow-xl ring-4 ring-white/30'
                : 'bg-white/15 hover:bg-white/25 text-white border-white/30'
            ]"
          >
            <div
              :class="[
                'w-12 h-12 rounded-2xl flex items-center justify-center flex-shrink-0 transition-transform group-hover:scale-105',
                planningFlow === 'zero' ? 'bg-emerald-100 text-emerald-700' : 'bg-white/20 text-white'
              ]"
            >
              <Layers class="w-6 h-6" />
            </div>
            <div class="space-y-1">
              <div class="flex items-center gap-2">
                <span class="font-black text-sm">2. Do zero (seguindo o padrão da plataforma)</span>
                <span
                  v-if="planningFlow === 'zero'"
                  class="text-[10px] font-extrabold px-2 py-0.5 rounded-full bg-emerald-600 text-white"
                >
                  Fluxo Ativo
                </span>
              </div>
              <p :class="['text-xs leading-relaxed', planningFlow === 'zero' ? 'text-stone-600' : 'text-amber-100']">
                Escolha qual dos <strong>5 Tipos Oficiais de Planejamento</strong> deseja fazer e abra o editor com as questões zeradas prontas para elaboração.
              </p>
            </div>
          </button>
        </div>
      </div>

      <!-- =================================================================== -->
      <!-- ETAPA DO FLUXO 1: UPLOAD E LEITURA INTELIGENTE DE MODELO (PDF/DOCX) -->
      <!-- =================================================================== -->
      <div
        v-if="planningFlow === 'modelo'"
        class="bg-white p-6 rounded-2xl border border-brand-200 shadow-soft space-y-5"
      >
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2 border-b border-pastel-border/70 pb-3">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-brand-100 text-brand-700 flex items-center justify-center">
              <FileText class="w-5 h-5" />
            </div>
            <div>
              <h3 class="font-black text-base text-stone-900">
                Importar Modelo de Planejamento (.PDF ou .DOCX)
              </h3>
              <p class="text-xs text-pastel-muted">
                Envie seu documento para que a JESS identifique Tipo, Atividades, Datas e Códigos BNCC e abra o editor da plataforma
              </p>
            </div>
          </div>
          <span class="text-[11px] font-bold px-3 py-1 rounded-full bg-brand-50 text-brand-700 border border-brand-200">
            Leitura Estruturada com IA Gemini
          </span>
        </div>

        <div
          @dragover.prevent="isModelDragging = true"
          @dragleave.prevent="isModelDragging = false"
          @drop.prevent="handleModelFileDrop"
          :class="[
            'border-2 border-dashed rounded-2xl p-6 text-center transition-all cursor-pointer flex flex-col items-center justify-center gap-3',
            isModelDragging
              ? 'border-brand-500 bg-brand-50/80 scale-[1.01]'
              : 'border-brand-200 bg-pastel-surface/50 hover:border-brand-400 hover:bg-brand-50/30'
          ]"
        >
          <input
            ref="modelFileInputRef"
            type="file"
            accept=".pdf,.docx,.txt"
            class="hidden"
            @change="handleModelFileSelect"
          />
          <div class="w-12 h-12 rounded-2xl bg-brand-100 text-brand-600 flex items-center justify-center">
            <UploadCloud class="w-6 h-6" />
          </div>
          <div class="space-y-1">
            <p class="text-sm font-black text-stone-800">
              {{ isParsingModel ? 'A JESS está lendo seu documento e identificando Tipo, Atividades, Datas e BNCC...' : 'Arraste seu documento (.PDF ou .DOCX) ou clique para selecionar' }}
            </p>
            <p class="text-xs text-stone-500">
              A IA extrairá automaticamente o Tipo de Planejamento, Atividades/Momentos, Datas e Códigos BNCC e abrirá o editor abaixo.
            </p>
          </div>
          <button
            type="button"
            :disabled="isParsingModel"
            @click="$refs.modelFileInputRef.click()"
            class="px-5 py-2.5 rounded-xl bg-brand-500 hover:bg-brand-600 disabled:opacity-50 text-white text-xs font-bold shadow-sm transition-all flex items-center gap-2 cursor-pointer"
          >
            <Sparkles class="w-4 h-4" />
            <span>{{ isParsingModel ? 'Analisando Documento com IA...' : 'Selecionar Modelo (.PDF ou .DOCX)' }}</span>
          </button>
        </div>

        <!-- Resultado da Identificação do Modelo -->
        <div
          v-if="parsedModelReport"
          class="p-5 rounded-2xl bg-emerald-50/70 border border-emerald-200 space-y-3"
        >
          <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
            <div class="flex items-center gap-2 text-emerald-900">
              <Check class="w-5 h-5 text-emerald-600" />
              <h4 class="font-black text-sm">
                Modelo Identificado pela JESS! Editor Aberto Abaixo para Edição e Acréscimo de Atividades
              </h4>
            </div>
            <span class="text-[11px] font-extrabold px-2.5 py-0.5 rounded-full bg-emerald-600 text-white">
              Tipo: {{ parsedModelReport.planTypeLabel || currentPlanTypeData?.title }}
            </span>
          </div>

          <p class="text-xs text-stone-700 leading-relaxed">
            {{ parsedModelReport.summary }}
          </p>

          <div class="grid grid-cols-1 sm:grid-cols-4 gap-3 pt-1">
            <div class="p-3 rounded-xl bg-white border border-emerald-200">
              <span class="text-[10px] font-bold uppercase text-stone-400 block">Tipo Identificado</span>
              <span class="text-xs font-black text-stone-800">{{ parsedModelReport.planTypeLabel || currentPlanTypeData?.title }}</span>
            </div>
            <div class="p-3 rounded-xl bg-white border border-emerald-200">
              <span class="text-[10px] font-bold uppercase text-stone-400 block">Datas / Período</span>
              <span class="text-xs font-black text-stone-800">{{ activePlanForm.period || (parsedModelReport.identifiedDates || []).join(', ') || 'Identificado' }}</span>
            </div>
            <div class="p-3 rounded-xl bg-white border border-emerald-200">
              <span class="text-[10px] font-bold uppercase text-stone-400 block">Códigos BNCC</span>
              <span class="text-xs font-black text-brand-700">{{ activePlanForm.bncc || 'Identificado no texto' }}</span>
            </div>
            <div class="p-3 rounded-xl bg-white border border-emerald-200">
              <span class="text-[10px] font-bold uppercase text-stone-400 block">Atividades / Momentos</span>
              <span class="text-xs font-black text-emerald-700">{{ editorMoments.length }} etapas carregadas no editor</span>
            </div>
          </div>
        </div>
      </div>

      <!-- =================================================================== -->
      <!-- ETAPA DO FLUXO 2 (OU TROCA DE TIPO): QUAL TIPO DESEJA FAZER?        -->
      <!-- =================================================================== -->
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-4">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
          <div>
            <h3 class="font-black text-base text-stone-900">
              {{ planningFlow === 'zero' ? '"Qual tipo de planejamento que deseja fazer?"' : 'Tipo de Planejamento Identificado / Selecionado' }}
            </h3>
            <p class="text-xs text-pastel-muted">
              {{ planningFlow === 'zero' ? 'Escolha um dos 5 tipos abaixo para abrir o editor com todas as questões zeradas seguindo o padrão da plataforma' : 'Você também pode alternar o tipo caso queira ajustar a classificação do modelo' }}
            </p>
          </div>
          <span class="text-[11px] font-bold text-brand-700 bg-brand-50 px-3 py-1 rounded-full border border-brand-200 self-start sm:self-auto">
            {{ currentPlanTypeData?.subtitle }}
          </span>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3.5">
          <div
            v-for="planType in planningTypes"
            :key="planType.id"
            @click="handleSelectTypeCard(planType.id)"
            :class="[
              'p-4 rounded-2xl border-2 transition-all cursor-pointer flex flex-col justify-between gap-3 text-left group',
              selectedType === planType.id && editorOpened
                ? 'border-brand-500 bg-brand-50/70 ring-2 ring-brand-500/20 shadow-soft'
                : 'border-pastel-border bg-white hover:border-brand-300 hover:bg-pastel-surface/40'
            ]"
          >
            <div class="flex items-center justify-between">
              <div :class="['w-10 h-10 rounded-xl flex items-center justify-center font-black transition-transform group-hover:scale-105', planType.colorClass]">
                <component :is="planType.icon" class="w-5 h-5" />
              </div>
              <span
                v-if="selectedType === planType.id && editorOpened"
                class="text-[10px] font-extrabold px-2 py-0.5 rounded-full bg-brand-500 text-white"
              >
                Selecionado
              </span>
            </div>

            <div>
              <span class="text-[10px] font-extrabold uppercase tracking-wider text-brand-600 block">
                {{ planType.subtitle }}
              </span>
              <h4 class="font-black text-xs text-stone-900 uppercase tracking-wider mt-0.5">
                {{ planType.title }}
              </h4>
              <p class="text-[11px] text-stone-500 mt-1 leading-relaxed line-clamp-3">
                {{ planType.whatIs }}
              </p>
            </div>

            <div class="pt-2 border-t border-pastel-border/60 flex items-center justify-between text-[10px] font-bold text-brand-700">
              <span>{{ planType.tag }}</span>
              <span>{{ getCountForType(planType) }} {{ getCountForType(planType) === 1 ? 'plano' : 'planos' }}</span>
            </div>
          </div>
        </div>

        <!-- Guia Pedagógico do Tipo Selecionado (O que é & Como deve ser montado) -->
        <div
          v-if="currentPlanTypeData && editorOpened"
          class="mt-4 p-4 rounded-2xl bg-gradient-to-r from-brand-50/90 via-amber-50/60 to-pastel-surface border border-brand-200/80 grid grid-cols-1 lg:grid-cols-12 gap-4"
        >
          <div class="lg:col-span-5 space-y-1.5">
            <div class="flex items-center gap-2">
              <Info class="w-4 h-4 text-brand-600 flex-shrink-0" />
              <span class="text-xs font-black text-stone-900 uppercase tracking-wider">
                O que é o {{ currentPlanTypeData.title }} ({{ currentPlanTypeData.subtitle }})
              </span>
            </div>
            <p class="text-xs text-stone-700 leading-relaxed">
              {{ currentPlanTypeData.whatIs }}
            </p>
          </div>

          <div class="lg:col-span-7 space-y-1.5 lg:border-l lg:border-brand-200/70 lg:pl-4">
            <div class="flex items-center gap-2">
              <Compass class="w-4 h-4 text-amber-600 flex-shrink-0" />
              <span class="text-xs font-black text-stone-900 uppercase tracking-wider">
                Como deve ser montado
              </span>
            </div>
            <p class="text-xs text-stone-700 leading-relaxed">
              {{ currentPlanTypeData.howToBuild }}
            </p>
          </div>
        </div>
      </div>

      <!-- Formulário Específico do Tipo + Listagem Lateral -->
      <div v-if="editorOpened" class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div class="lg:col-span-2 bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
          <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2 border-b border-pastel-border/70 pb-3">
            <div>
              <div class="flex items-center gap-2">
                <h3 class="font-black text-base text-stone-900">
                  Editor: {{ currentPlanTypeData?.title }}
                </h3>
                <span class="text-[10.5px] font-extrabold px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-800">
                  {{ planningFlow === 'modelo' ? 'Carregado de Modelo' : 'Do Zero (Questões Zeradas)' }}
                </span>
              </div>
              <p class="text-xs text-pastel-muted mt-0.5">
                Preencha ou edite os campos, altere/acrescente atividades e conte com o apoio da JESS para BNCC e Adaptações PEI
              </p>
            </div>
            <button
              type="button"
              @click="resetFormToZero(selectedType)"
              class="text-xs font-bold px-3 py-1.5 rounded-xl bg-pastel-surface hover:bg-rose-50 text-stone-600 hover:text-rose-700 border border-pastel-border transition-colors self-start sm:self-auto cursor-pointer"
            >
              Zerar Questões do Editor
            </button>
          </div>

          <!-- REGRA ESPECIAL PEI: AJUDA DA IA DESDE O COMEÇO (VINCULADO AO ALUNO) -->
          <div
            v-if="selectedType === 'pei'"
            class="p-4 rounded-2xl bg-gradient-to-r from-emerald-50 via-brand-50/60 to-amber-50/50 border-2 border-emerald-300 space-y-3"
          >
            <div class="flex items-start gap-3">
              <JessAvatar2D size="sm" badge />
              <div class="flex-1 space-y-1">
                <div class="flex items-center gap-2 flex-wrap">
                  <span class="text-xs font-black text-emerald-950 uppercase tracking-wider">
                    Assistência JESS Desde o Início (PEI Vinculado ao Estudante)
                  </span>
                  <span class="text-[10px] font-bold px-2 py-0.5 rounded-full bg-emerald-600 text-white">
                    Obrigatório no PEI
                  </span>
                </div>
                <p class="text-xs text-stone-700 leading-relaxed">
                  Como o <strong>PEI é vinculado diretamente a um aluno</strong> (e não apenas à turma), selecione ou digite o nome do estudante abaixo para que a JESS busque suas características cadastradas (laudo/CID, barreiras, tecnologias assistivas e scores) e estruture o PEI completo desde o começo!
                </p>
              </div>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-3 gap-2.5 pt-1">
              <div class="sm:col-span-2">
                <input
                  v-model="adaptationStudentQuery"
                  list="registered-students-datalist"
                  type="text"
                  placeholder="Digite ou selecione o aluno cadastrado (ex: Lucas Gabriel, ANDREZIN)..."
                  class="w-full bg-white border border-emerald-300 px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-emerald-600"
                />
              </div>
              <button
                type="button"
                :disabled="isAdaptingWithAi"
                @click="runStudentAdaptationWithAi"
                class="px-4 py-2 rounded-xl bg-emerald-600 hover:bg-emerald-700 disabled:opacity-50 text-white text-xs font-bold shadow-sm transition-all flex items-center justify-center gap-1.5 cursor-pointer"
              >
                <Sparkles class="w-4 h-4" />
                <span>{{ isAdaptingWithAi ? 'Construindo PEI...' : 'Construir PEI com a JESS' }}</span>
              </button>
            </div>

            <!-- Alerta em tempo real caso o estudante não tenha características de PEI descritas -->
            <div
              v-if="targetStudentWarning"
              class="p-3 rounded-xl bg-rose-50 border border-rose-300 text-rose-800 text-xs font-semibold flex items-center gap-2"
            >
              <AlertCircle class="w-4 h-4 text-rose-600 flex-shrink-0" />
              <span>{{ targetStudentWarning }}</span>
            </div>
          </div>

          <form @submit.prevent="savePlan" class="space-y-4">
            <!-- Cabeçalho Comum de Identificação Básica -->
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  {{ selectedType === 'diario' ? 'Título / Tema Específico da Aula' : selectedType === 'pei' ? 'Título do PEI Colaborativo' : 'Título do Planejamento / Unidade' }}
                  <span class="block text-[11px] font-normal text-stone-500 normal-case tracking-normal mt-0.5">
                    {{ selectedType === 'diario' ? 'Tema central e conteúdo que será trabalhado na aula de hoje.' : selectedType === 'pei' ? 'Nome do estudante e foco da adaptação pedagógica individualizada.' : 'Nome claro da unidade temática ou projeto pedagógico.' }}
                  </span>
                </label>
                <input
                  v-model="activePlanForm.title"
                  required
                  type="text"
                  :placeholder="currentPlanTypeData?.titlePlaceholder"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  {{ selectedType === 'pei' ? 'Estudante Público-Alvo (Educação Especial)' : 'Turma / Estudante' }}
                  <span class="block text-[11px] font-normal text-stone-500 normal-case tracking-normal mt-0.5">
                    {{ selectedType === 'pei' ? 'Selecione o estudante cadastrado para o qual o PEI será elaborado.' : 'Selecione a turma regular ou o estudante cadastrado no sistema.' }}
                  </span>
                </label>
                <select
                  v-model="activePlanForm.classTarget"
                  @change="handleTargetChange"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                >
                  <option value="" disabled>{{ (students.length === 0 && registeredClasses.length === 0) ? 'Carregando opções...' : 'Selecione o estudante ou a turma' }}</option>
                  <optgroup v-if="students.length > 0" label="Estudantes Cadastrados (Todos)">
                    <option
                      v-for="st in students"
                      :key="st.id"
                      :value="`Individual (${st.name} - ${st.hasSpecialNeeds ? 'PEI' : 'Geral'})`"
                    >
                      Individual ({{ st.name }} - {{ st.className || 'Turma' }}{{ st.hasSpecialNeeds ? ' • PEI' : '' }})
                    </option>
                  </optgroup>
                  <optgroup v-if="registeredClasses.length > 0" label="Turmas Regulares Cadastradas">
                    <option
                      v-for="cls in registeredClasses"
                      :key="cls.id"
                      :value="`${cls.name} - ${cls.shift}`"
                    >
                      {{ cls.name }} - {{ cls.shift }} ({{ cls.grade }})
                    </option>
                  </optgroup>
                </select>
              </div>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  Disciplina / Componente Curricular
                  <span class="block text-[11px] font-normal text-stone-500 normal-case tracking-normal mt-0.5">
                    Área de conhecimento ou componente curricular da BNCC.
                  </span>
                </label>
                <select
                  v-model="activePlanForm.subject"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                >
                  <option value="Matemática">Matemática</option>
                  <option value="Língua Portuguesa">Língua Portuguesa</option>
                  <option value="Ciências da Natureza">Ciências da Natureza</option>
                  <option value="História & Geografia">História & Geografia</option>
                  <option value="Arte / Projetos">Arte / Projetos</option>
                  <option value="Educação Física">Educação Física</option>
                  <option value="Multidisciplinar / AEE">Multidisciplinar / AEE</option>
                </select>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  {{ selectedType === 'anual' ? 'Ano Letivo / Calendário' : selectedType === 'bimestral_trimestral' ? 'Bimestre ou Trimestre' : selectedType === 'mensal_semanal' ? 'Mês e Semana de Referência' : selectedType === 'diario' ? 'Data / Duração da Aula' : 'Vigência do PEI' }}
                  <span class="block text-[11px] font-normal text-stone-500 normal-case tracking-normal mt-0.5">
                    {{ selectedType === 'anual' ? 'Ano letivo de vigência e total de dias letivos (ex: 2026).' : selectedType === 'bimestral_trimestral' ? 'Período do ciclo de avaliação (ex: 1º Bimestre - Fev a Abr).' : selectedType === 'mensal_semanal' ? 'Mês e semana de aplicação das aulas (ex: Março - Sem 4).' : selectedType === 'diario' ? 'Data e tempo total estimado da aula (ex: 50 minutos).' : 'Período de vigência e ciclo de revisão (ex: Bimestral 2026).' }}
                  </span>
                </label>
                <input
                  v-model="activePlanForm.period"
                  type="text"
                  :placeholder="currentPlanTypeData?.periodPlaceholder"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider mb-1">
                  Códigos / Habilidades BNCC
                  <span class="block text-[11px] font-normal text-stone-500 normal-case tracking-normal mt-0.5">
                    Digite o código alfanumérico da habilidade (ex: EF05CI02, EF01MA06).
                  </span>
                </label>
                <div class="flex gap-1.5">
                  <input
                    v-model="activePlanForm.bncc"
                    type="text"
                    placeholder="Ex: EF05CI02, EF01MA06"
                    class="flex-1 min-w-0 bg-pastel-surface border border-pastel-border px-3 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-500"
                  />
                  <button
                    type="button"
                    :disabled="!activePlanForm.bncc.trim() || isDecodingBncc"
                    @click="decodeBnccWithJess"
                    title="Decodificar código BNCC com a JESS (Regras 1, 2 e 3)"
                    class="px-3 py-2 rounded-xl bg-brand-500 hover:bg-brand-600 disabled:opacity-40 text-white text-[11px] font-bold flex items-center gap-1 flex-shrink-0 cursor-pointer transition-all"
                  >
                    <Sparkles class="w-3.5 h-3.5" />
                    <span>{{ isDecodingBncc ? '...' : 'Decodificar' }}</span>
                  </button>
                </div>
              </div>
            </div>

            <!-- Painel de Decodificação Oficial BNCC (Regras 1, 2 e 3) -->
            <div
              v-if="bnccDecodedResult"
              class="p-4 rounded-2xl bg-brand-50/80 border border-brand-200 space-y-3"
            >
              <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                <div class="flex items-center gap-2 text-brand-900">
                  <Sparkles class="w-4 h-4 text-brand-600" />
                  <h4 class="text-xs font-black uppercase tracking-wider">
                    Decodificação Oficial BNCC & Plano de Ação Inclusivo (JESS)
                  </h4>
                </div>
                <div class="flex items-center gap-2">
                  <button
                    type="button"
                    @click="applyDecodedBnccToForm"
                    class="px-3 py-1 rounded-lg bg-brand-600 hover:bg-brand-700 text-white text-[11px] font-bold cursor-pointer transition-colors"
                  >
                    Aplicar Procedimentos no Editor
                  </button>
                  <button
                    type="button"
                    @click="bnccDecodedResult = null"
                    class="text-xs font-bold text-stone-500 hover:text-stone-800 px-2"
                  >
                    Fechar
                  </button>
                </div>
              </div>
              <pre class="text-xs text-stone-800 whitespace-pre-wrap font-sans bg-white p-3.5 rounded-xl border border-brand-200/80 leading-relaxed">{{ bnccDecodedResult.formattedAnalysis }}</pre>
            </div>

            <!-- ========================================================= -->
            <!-- 1. CAMPOS ÚNICOS: PLANEJAMENTO ANUAL (A VISÃO MACRO)      -->
            <!-- ========================================================= -->
            <div v-if="selectedType === 'anual'" class="space-y-3.5 pt-2 border-t border-pastel-border/70">
              <div class="flex items-center justify-between">
                <span class="text-xs font-black text-brand-900 uppercase tracking-wider">
                  Estrutura Macro do Planejamento Anual (Alinhado à BNCC, Calendário Escolar e PPP)
                </span>
                <span class="text-[10px] font-bold text-brand-700 bg-brand-50 px-2 py-0.5 rounded border border-brand-200">
                  7 Campos Obrigatórios do Ano Letivo
                </span>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">
                  1. Identificação Institucional (Escola, Professor(a), Disciplina, Ano/Série e Diretrizes do PPP)
                  <span class="block text-[11px] font-normal text-stone-500 mt-0.5">
                    Informe escola, nome do professor, disciplina, turma e alinhamento ao PPP.
                  </span>
                </label>
                <input
                  v-model="customFields.identificacao"
                  type="text"
                  placeholder="Ex: Escola Municipal Paulo Freire | Profa. Kero Albuquerque | Ciências | 5º Ano A | Alinhado ao PPP 2026"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-brand-200 bg-brand-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-brand-900">
                    2. Objetivos Gerais da Disciplina para o Ano
                    <span class="block text-[11px] font-normal text-brand-700 mt-0.5">
                      Grandes metas de aprendizagem que a turma deve atingir até o fim do ano letivo.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.objetivosGerais"
                    rows="3"
                    placeholder="Defina as grandes metas formativas que a turma deve alcançar até o final do ano letivo..."
                    class="w-full bg-white border border-brand-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-amber-200 bg-amber-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-amber-900">
                    3. Competências e Habilidades (Baseadas na BNCC / Currículo)
                    <span class="block text-[11px] font-normal text-amber-700 mt-0.5">
                      Competências gerais e habilidades da BNCC estruturantes do currículo no ano.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.competenciasBncc"
                    rows="3"
                    placeholder="Descreva as competências gerais/específicas da BNCC ou currículo estadual/municipal previstas..."
                    class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>

              <div class="p-3.5 rounded-xl border border-orange-200 bg-orange-50/30 space-y-1.5">
                <label class="block text-xs font-black text-orange-900">
                  4. Conteúdos Programáticos Divididos em Eixos Temáticos (Distribuição pelos Meses + Margem para Imprevistos)
                  <span class="block text-[11px] font-normal text-orange-700 mt-0.5">
                    Distribuição dos blocos temáticos ao longo dos meses, prevendo margem de flexibilidade.
                  </span>
                </label>
                <textarea
                  v-model="customFields.conteudosEixos"
                  rows="3"
                  placeholder="Ex: Eixo 1 (Fev-Abr): Matéria e Energia | Eixo 2 (Mai-Jul): Vida e Evolução | Eixo 3 (Ago-Nov): Terra e Universo + 2 semanas de flexibilidade..."
                  class="w-full bg-white border border-orange-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-emerald-200 bg-emerald-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-emerald-900">
                    5. Metodologia Geral (Como Pretende Ensinar ao Longo do Ano)
                    <span class="block text-[11px] font-normal text-emerald-700 mt-0.5">
                      Abordagens pedagógicas, práticas investigativas e estratégias de inclusão DUA ao longo do ano.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.metodologiaGeral"
                    rows="2"
                    placeholder="Abordagens pedagógicas, práticas investigativas, Desenho Universal para a Aprendizagem (DUA)..."
                    class="w-full bg-white border border-emerald-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-blue-200 bg-blue-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-blue-900">
                    6. Sistema Geral de Avaliação (Diagnóstica, Formativa e Somativa)
                    <span class="block text-[11px] font-normal text-blue-700 mt-0.5">
                      Estrutura avaliativa com momentos diagnósticos, formativos contínuos e somativos.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.sistemaAvaliacao"
                    rows="2"
                    placeholder="Como o aprendizado será diagnosticado no início, acompanhado no processo (formativa) e consolidado (somativa)..."
                    class="w-full bg-white border border-blue-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">
                  7. Referências Bibliográficas e Documentos Norteadores
                  <span class="block text-[11px] font-normal text-stone-500 mt-0.5">
                    BNCC, PPP da escola, livros didáticos adotados, artigos e materiais de consulta.
                  </span>
                </label>
                <input
                  v-model="customFields.referenciasBibliograficas"
                  type="text"
                  placeholder="Ex: BRASIL. Base Nacional Comum Curricular (BNCC); Projeto Político Pedagógico (PPP) da Escola; Livro Didático adotado..."
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>
            </div>

            <!-- ========================================================= -->
            <!-- 2. CAMPOS ÚNICOS: PLANEJAMENTO BIMESTRAL OU TRIMESTRAL    -->
            <!-- ========================================================= -->
            <div v-else-if="selectedType === 'bimestral_trimestral'" class="space-y-3.5 pt-2 border-t border-pastel-border/70">
              <div class="flex items-center justify-between">
                <span class="text-xs font-black text-amber-900 uppercase tracking-wider">
                  Recorte Tático do Ciclo (Divisão de 2 a 3 Meses do Plano Anual)
                </span>
                <span class="text-[10px] font-bold text-amber-800 bg-amber-50 px-2 py-0.5 rounded border border-amber-200">
                  6 Campos Táticos do Ciclo
                </span>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-amber-200 bg-amber-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-amber-900">
                    1. Objetivos Específicos para o Bimestre / Trimestre
                    <span class="block text-[11px] font-normal text-amber-700 mt-0.5">
                      Recorte das metas do plano anual prioritárias para este ciclo avaliativo.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.objetivosEspecificos"
                    rows="3"
                    placeholder="Recorte das metas do Plano Anual previstas especificamente para este ciclo de avaliação..."
                    class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-brand-200 bg-brand-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-brand-900">
                    2. Detalhamento dos Conteúdos que Serão Abordados
                    <span class="block text-[11px] font-normal text-brand-700 mt-0.5">
                      Desdobramento detalhado dos conceitos e objetos de conhecimento do período.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.detalhamentoConteudos"
                    rows="3"
                    placeholder="Desdobramento detalhado dos tópicos, conceitos e objetos de conhecimento do período..."
                    class="w-full bg-white border border-brand-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>

              <div class="p-3.5 rounded-xl border border-orange-200 bg-orange-50/30 space-y-1.5">
                <label class="block text-xs font-black text-orange-900">
                  3. Cronograma Básico de Distribuição das Aulas pelas Semanas Úteis
                  <span class="block text-[11px] font-normal text-orange-700 mt-0.5">
                    Distribuição da carga horária e temas semana a semana no calendário.
                  </span>
                </label>
                <textarea
                  v-model="customFields.cronogramaSemanas"
                  rows="2"
                  placeholder="Ex: Semanas 1 e 2: Introdução e Diagnóstico | Semanas 3 a 5: Práticas e Projetos | Semanas 6 a 8: Revisão e Avaliações..."
                  class="w-full bg-white border border-orange-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>

              <div class="p-3.5 rounded-xl border border-emerald-200 bg-emerald-50/40 space-y-1.5">
                <label class="block text-xs font-black text-emerald-900">
                  4. Estratégias Metodológicas Específicas para os Temas do Período
                  <span class="block text-[11px] font-normal text-emerald-700 mt-0.5">
                    Oficinas, experimentos, rotação por estações DUA e recursos do ciclo.
                  </span>
                </label>
                <textarea
                  v-model="customFields.estrategiasMetodologicas"
                  rows="2"
                  placeholder="Oficinas, experimentos, leituras guiadas, estações de rotação DUA e recursos para os temas deste ciclo..."
                  class="w-full bg-white border border-emerald-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-blue-200 bg-blue-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-blue-900">
                    5. Instrumentos e Datas de Avaliação (Provas, Seminários, Trabalhos, Relatórios)
                    <span class="block text-[11px] font-normal text-blue-700 mt-0.5">
                      Provas, seminários, trabalhos práticos, relatórios e datas previstas.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.instrumentosAvaliacao"
                    rows="2"
                    placeholder="Ex: Seminário em grupos (15/03), Trabalho prático (30/03), Prova Bimestral (14/04)..."
                    class="w-full bg-white border border-blue-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-purple-200 bg-purple-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-purple-900">
                    6. Critérios de Avaliação (O que Será Cobrado e com Qual Peso)
                    <span class="block text-[11px] font-normal text-purple-700 mt-0.5">
                      O que será avaliado em cada atividade e o peso/percentual de cada nota.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.criteriosPesosAvaliacao"
                    rows="2"
                    placeholder="Ex: Trabalho prático (Peso 3,0) + Seminário oral/visual (Peso 3,0) + Prova escrita/adaptada (Peso 4,0)..."
                    class="w-full bg-white border border-purple-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>
            </div>

            <!-- ========================================================= -->
            <!-- 3. CAMPOS ÚNICOS: PLANEJAMENTO MENSAL E SEMANAL           -->
            <!-- ========================================================= -->
            <div v-else-if="selectedType === 'mensal_semanal'" class="space-y-3.5 pt-2 border-t border-pastel-border/70">
              <div class="flex items-center justify-between">
                <span class="text-xs font-black text-orange-900 uppercase tracking-wider">
                  Rotina e Operação de Curto Prazo (Horas-Atividade & Ajuste de Ritmo)
                </span>
                <span class="text-[10px] font-bold text-orange-800 bg-orange-50 px-2 py-0.5 rounded border border-orange-200">
                  Campos Operacionais da Semana
                </span>
              </div>

              <div class="p-3.5 rounded-xl border border-orange-200 bg-orange-50/40 space-y-1.5">
                <label class="block text-xs font-black text-orange-900">
                  1. Divisão Exata de Conteúdos por Dia da Semana e por Turma (Blocos de Aulas)
                  <span class="block text-[11px] font-normal text-orange-700 mt-0.5">
                    Distribuição detalhada do que será lecionado em cada bloco de aula na semana.
                  </span>
                </label>
                <textarea
                  v-model="customFields.divisaoSemanalConteudos"
                  rows="3"
                  placeholder="Ex: Segunda (2 aulas): Introdução ao tema | Quarta (2 aulas): Prática em duplas | Sexta (1 aula): Consolidação..."
                  class="w-full bg-white border border-orange-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>

              <div class="p-3.5 rounded-xl border border-amber-200 bg-amber-50/40 space-y-1.5">
                <label class="block text-xs font-black text-amber-900">
                  2. Adaptação de Ritmo / Revisão da Semana Anterior (Conforme Aprendizado Real da Turma)
                  <span class="block text-[11px] font-normal text-amber-700 mt-0.5">
                    Ajustes e reforços necessários com base nas dúvidas e ritmo real demonstrado pela turma.
                  </span>
                </label>
                <textarea
                  v-model="customFields.revisaoAjusteRitmo"
                  rows="2"
                  placeholder="A turma teve dificuldade na semana anterior? Indique os pontos de revisão ou ajuste de ritmo incluídos nesta semana..."
                  class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-brand-200 bg-brand-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-brand-900">
                    3. Páginas de Livros Didáticos, Apostilas ou Textos de Apoio
                    <span class="block text-[11px] font-normal text-brand-700 mt-0.5">
                      Capítulos, páginas específicas do livro e fichas impressas que serão utilizadas.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.materiaisLivrosPaginas"
                    rows="2"
                    placeholder="Ex: Livro Didático Cap. 3 (págs. 42 a 48), Apostila Municipal págs. 12-15 e ficha complementar..."
                    class="w-full bg-white border border-brand-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-blue-200 bg-blue-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-blue-900">
                    4. Tarefas de Casa ou Atividades Extraclasse
                    <span class="block text-[11px] font-normal text-blue-700 mt-0.5">
                      Exercícios de fixação, pesquisas com a família ou atividades práticas para casa.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.tarefasExtraclasse"
                    rows="2"
                    placeholder="Exercícios para casa, entrevista com a família, leitura prévia ou atividade prática extraclasse..."
                    class="w-full bg-white border border-blue-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>

              <div class="p-3.5 rounded-xl border border-purple-200 bg-purple-50/40 space-y-1.5">
                <label class="block text-xs font-black text-purple-900">
                  5. Previsão de Recursos Físicos e Agendamentos (Laboratório, Quadra, Projetor, Cópias na Secretaria)
                  <span class="block text-[11px] font-normal text-purple-700 mt-0.5">
                    Reserva de laboratório, quadra esportiva, projetor multimídia ou pedido de cópias na secretaria.
                  </span>
                </label>
                <textarea
                  v-model="customFields.previsaoRecursosFisicos"
                  rows="2"
                  placeholder="Ex: Reservar laboratório de ciências (quarta), projetor multimídia e solicitar 28 cópias ampliadas na secretaria..."
                  class="w-full bg-white border border-purple-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>
            </div>

            <!-- ========================================================= -->
            <!-- 4. CAMPOS ÚNICOS: PLANEJAMENTO DIÁRIO / PLANO DE AULA     -->
            <!-- ========================================================= -->
            <div v-else-if="selectedType === 'diario'" class="space-y-3.5 pt-2 border-t border-pastel-border/70">
              <div class="flex items-center justify-between">
                <span class="text-xs font-black text-rose-900 uppercase tracking-wider">
                  Roteiro Milimetrado de uma Única Aula (O Passo a Passo em Sala)
                </span>
                <span class="text-[10px] font-bold text-rose-800 bg-rose-50 px-2 py-0.5 rounded border border-rose-200">
                  6 Campos do Plano de Aula
                </span>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-rose-200 bg-rose-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-rose-900">
                    1. Objetivo de Aprendizagem ("O que o aluno deve entender ao final destes 50 min?")
                    <span class="block text-[11px] font-normal text-rose-700 mt-0.5">
                      O que o aluno deve compreender, realizar ou explicar ao final destes 50 minutos.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.objetivoAprendizagem"
                    rows="2"
                    placeholder='Ex: "Identificar as características do relevo brasileiro e diferenciar planalto de planície."'
                    class="w-full bg-white border border-rose-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-amber-200 bg-amber-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-amber-900">
                    2. Tempo Estimado para Cada Etapa (Cronograma Interno da Aula)
                    <span class="block text-[11px] font-normal text-amber-700 mt-0.5">
                      Divisão dos minutos entre acolhida, explicação, prática e fechamento.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.cronogramaInternoTempo"
                    rows="2"
                    placeholder="Ex: 10 min: Engajamento Inicial | 30 min: Desenvolvimento (15 min explicação + 15 min prática) | 10 min: Fechamento"
                    class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>

              <div class="space-y-2.5">
                <label class="block text-xs font-black text-stone-800 uppercase tracking-wider">
                  3. Passo a Passo Metodológico (Introdução, Desenvolvimento e Conclusão)
                  <span class="block text-[11px] font-normal text-stone-500 normal-case tracking-normal mt-0.5">
                    Roteiro pedagógico sequencial para conduzir a turma durante a aula.
                  </span>
                </label>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
                  <div class="p-3 rounded-xl border border-brand-200 bg-brand-50/40 space-y-1">
                    <span class="text-xs font-black text-brand-900 block">
                      3.1 Engajamento Inicial (Introdução)
                      <span class="block text-[10.5px] font-normal text-brand-700 mt-0.5">
                        Como captar a atenção e ativar conhecimentos prévios nos primeiros minutos.
                      </span>
                    </span>
                    <textarea
                      v-model="customFields.passoIntroducao"
                      rows="3"
                      placeholder="Como chamar a atenção da turma nos primeiros minutos e ativar o conhecimento prévio..."
                      class="w-full bg-white border border-brand-200 p-2 rounded-lg text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                    ></textarea>
                  </div>

                  <div class="p-3 rounded-xl border border-emerald-200 bg-emerald-50/40 space-y-1">
                    <span class="text-xs font-black text-emerald-900 block">
                      3.2 Desenvolvimento (Explicação & Prática)
                      <span class="block text-[10.5px] font-normal text-emerald-700 mt-0.5">
                        Como o conteúdo será transmitido e qual atividade prática os alunos realizarão.
                      </span>
                    </span>
                    <textarea
                      v-model="customFields.passoDesenvolvimento"
                      rows="3"
                      placeholder="Como o conteúdo será explicado e qual atividade prática os estudantes realizarão..."
                      class="w-full bg-white border border-emerald-200 p-2 rounded-lg text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                    ></textarea>
                  </div>

                  <div class="p-3 rounded-xl border border-purple-200 bg-purple-50/40 space-y-1">
                    <span class="text-xs font-black text-purple-900 block">
                      3.3 Fechamento (Conclusão / Sistematização)
                      <span class="block text-[10.5px] font-normal text-purple-700 mt-0.5">
                        Síntese coletiva dos conceitos e checagem final antes do término da aula.
                      </span>
                    </span>
                    <textarea
                      v-model="customFields.passoConclusao"
                      rows="3"
                      placeholder="Sistematização final dos conceitos e síntese coletiva antes do término da aula..."
                      class="w-full bg-white border border-purple-200 p-2 rounded-lg text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                    ></textarea>
                  </div>
                </div>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-blue-200 bg-blue-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-blue-900">
                    4. Recursos Didáticos (Links de Vídeos, Slides, Jogos, Mapas, Folhas Impressas)
                    <span class="block text-[11px] font-normal text-blue-700 mt-0.5">
                      Vídeos, slides, folhas impressas, materiais manipuláveis ou jogos utilizados.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.recursosDidaticos"
                    rows="2"
                    placeholder="Ex: Mapa tátil em relevo, slides de alto contraste, vídeo curto legendado (3 min) e folhas impressas..."
                    class="w-full bg-white border border-blue-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-emerald-200 bg-emerald-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-emerald-900">
                    5. Avaliação da Aula (Checagem Rápida de Entendimento)
                    <span class="block text-[11px] font-normal text-emerald-700 mt-0.5">
                      Estratégia para verificar rapidamente se os alunos compreenderam o conteúdo.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.avaliacaoRapidaAula"
                    rows="2"
                    placeholder="Como checar rapidamente se os alunos entenderam? (Ex: pergunta rápida no fim da aula, exercício curto ou semáforo)..."
                    class="w-full bg-white border border-emerald-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>
            </div>

            <!-- ========================================================= -->
            <!-- 5. CAMPOS ÚNICOS: PEI - PLANO EDUCACIONAL INDIVIDUALIZADO -->
            <!-- ========================================================= -->
            <div v-else-if="selectedType === 'pei'" class="space-y-3.5 pt-2 border-t border-pastel-border/70">
              <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                <span class="text-xs font-black text-emerald-900 uppercase tracking-wider">
                  Construção Colaborativa do PEI (Regente + AEE + Coordenação + Família + Saúde)
                </span>
                <span class="text-[10px] font-bold text-emerald-800 bg-emerald-50 px-2 py-0.5 rounded border border-emerald-200">
                  8 Campos Exclusivos do Protocolo PEI
                </span>
              </div>

              <div>
                <label class="block text-xs font-bold text-stone-700 mb-1">
                  1. Equipe Colaborativa Responsável (Professor Regente, AEE, Coordenação, Família e Profissionais de Saúde)
                  <span class="block text-[11px] font-normal text-stone-500 mt-0.5">
                    Professores regentes, professor de AEE, coordenação pedagógica, família e profissionais de saúde.
                  </span>
                </label>
                <input
                  v-model="customFields.equipeColaborativa"
                  type="text"
                  placeholder="Ex: Profa. Regente, Prof. AEE, Coordenação Pedagógica, Mãe/Responsável e Psicóloga/Fonoaudióloga"
                  class="w-full bg-pastel-surface border border-pastel-border px-3.5 py-2 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                />
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-brand-200 bg-brand-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-brand-900">
                    2. Dados e Histórico (Identificação, Laudos Médicos, Histórico Escolar e Contexto Familiar)
                    <span class="block text-[11px] font-normal text-brand-700 mt-0.5">
                      Identificação, laudos médicos, CID, histórico escolar e contexto familiar relevante.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.dadosHistoricoAluno"
                    rows="3"
                    placeholder="Identificação do estudante, laudos/CID (se houver), trajetória escolar prévia e participação da família..."
                    class="w-full bg-white border border-brand-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-amber-200 bg-amber-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-amber-900">
                    3. Avaliação Inicial / Linha de Base (Habilidades Cognitivas, Motoras, Sociais e Comunicativas)
                    <span class="block text-[11px] font-normal text-amber-700 mt-0.5">
                      Habilidades atuais do aluno, barreiras de aprendizagem, potencialidades e hiperfocos.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.avaliacaoLinhaBase"
                    rows="3"
                    placeholder="O que o aluno já consegue fazer com ou sem ajuda, barreiras de aprendizagem, interesses (hiperfocos) e potencialidades..."
                    class="w-full bg-white border border-amber-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>

              <div class="p-3.5 rounded-xl border border-emerald-200 bg-emerald-50/40 space-y-1.5">
                <label class="block text-xs font-black text-emerald-900">
                  4. Objetivos Individuais (Metas de Curto, Médio e Longo Prazo + Adaptações de Pequeno ou Grande Porte)
                  <span class="block text-[11px] font-normal text-emerald-700 mt-0.5">
                    Metas de curto/médio prazo e classificação (pequeno porte: tempo/recursos; grande porte: flexibilização de conteúdo).
                  </span>
                </label>
                <textarea
                  v-model="customFields.objetivosIndividuaisPorte"
                  rows="2"
                  placeholder="Metas específicas para o estudante: indique se envolve adaptações de pequeno porte (mais tempo, fonte ampliada) ou grande porte (flexibilização/supressão de conteúdos)..."
                  class="w-full bg-white border border-emerald-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                ></textarea>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-orange-200 bg-orange-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-orange-900">
                    5. Metodologias Adaptadas (Como o Conteúdo Será Ensinado)
                    <span class="block text-[11px] font-normal text-orange-700 mt-0.5">
                      Estratégias específicas: rotinas visuais, material concreto, apoio PECS e comandos fragmentados.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.metodologiasAdaptadas"
                    rows="2"
                    placeholder="Uso de material concreto, comunicação alternativa (CAA/PECS), rotinas visuais, fragmentação de enunciados..."
                    class="w-full bg-white border border-orange-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-blue-200 bg-blue-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-blue-900">
                    6. Tecnologia Assistiva (Recursos de Apoio Necessários)
                    <span class="block text-[11px] font-normal text-blue-700 mt-0.5">
                      Recursos de apoio necessários (ex: engrossador de lápis, abafador de ruídos, Time Timer, pranchas CAA).
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.tecnologiaAssistiva"
                    rows="2"
                    placeholder="Ex: Engrossador de lápis, tablet com pranchas de comunicação, leitor de tela, lupa eletrônica, Time Timer, abafador..."
                    class="w-full bg-white border border-blue-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div class="p-3.5 rounded-xl border border-purple-200 bg-purple-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-purple-900">
                    7. Critérios de Avaliação Específicos (Progresso Individual no PEI)
                    <span class="block text-[11px] font-normal text-purple-700 mt-0.5">
                      Avaliação do progresso pautada exclusivamente nas metas do próprio PEI, sem comparar com a média da turma.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.criteriosAvaliacaoPei"
                    rows="2"
                    placeholder="Como o sucesso será medido em relação aos objetivos traçados no próprio PEI (sem comparação com a média da turma)..."
                    class="w-full bg-white border border-purple-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>

                <div class="p-3.5 rounded-xl border border-rose-200 bg-rose-50/40 space-y-1.5">
                  <label class="block text-xs font-black text-rose-900">
                    8. Cronograma de Revisão (Datas de Reavaliação pela Equipe)
                    <span class="block text-[11px] font-normal text-rose-700 mt-0.5">
                      Datas programadas para a equipe multiprofissional e responsáveis se reunirem e reavaliarem o PEI.
                    </span>
                  </label>
                  <textarea
                    v-model="customFields.cronogramaRevisaoPei"
                    rows="2"
                    placeholder="Datas bimestrais ou semestrais para a equipe multiprofissional e família se reunirem e reavaliarem o PEI..."
                    class="w-full bg-white border border-rose-200 p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                  ></textarea>
                </div>
              </div>
            </div>

            <!-- ========================================================= -->
            <!-- EDITOR DE ATIVIDADES E MOMENTOS (EDITÁVEL / ACRÉSCIMO)    -->
            <!-- ========================================================= -->
            <div class="space-y-3.5 pt-3 border-t border-pastel-border/70">
              <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                <div>
                  <span class="text-xs font-black text-stone-900 uppercase tracking-wider flex items-center gap-1.5">
                    <Layers class="w-4 h-4 text-brand-600" />
                    <span>Atividades & Momentos Didáticos (Altere ou Acrescente)</span>
                  </span>
                  <p class="text-[11px] text-pastel-muted">
                    Edite as etapas identificadas do modelo ou acrescente novos momentos e atividades ao seu planejamento
                  </p>
                </div>
                <button
                  type="button"
                  @click="addEditorMoment"
                  class="px-3 py-1.5 rounded-xl bg-brand-50 hover:bg-brand-100 text-brand-800 border border-brand-200 text-xs font-bold flex items-center gap-1.5 self-start sm:self-auto cursor-pointer transition-colors"
                >
                  <Plus class="w-3.5 h-3.5" />
                  <span>Acrescentar Momento / Atividade</span>
                </button>
              </div>

              <div v-if="editorMoments.length > 0" class="space-y-3">
                <div
                  v-for="(mom, mIdx) in editorMoments"
                  :key="mom.id || mIdx"
                  class="p-4 rounded-2xl border border-pastel-border bg-pastel-surface/40 space-y-3"
                >
                  <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                    <div class="flex items-center gap-2 flex-1">
                      <span class="w-6 h-6 rounded-full bg-brand-600 text-white text-xs font-black flex items-center justify-center flex-shrink-0">
                        {{ mIdx + 1 }}
                      </span>
                      <input
                        v-model="mom.title"
                        type="text"
                        placeholder="Título do Momento ou Atividade..."
                        class="flex-1 bg-white border border-pastel-border px-3 py-1.5 rounded-xl text-xs font-bold text-stone-800 focus:outline-none focus:border-brand-500"
                      />
                    </div>
                    <div class="flex items-center gap-2">
                      <input
                        v-model="mom.duration"
                        type="text"
                        placeholder="Ex: 20 min"
                        class="w-24 bg-white border border-pastel-border px-2.5 py-1.5 rounded-xl text-xs font-semibold text-stone-700 focus:outline-none focus:border-brand-500"
                      />
                      <button
                        type="button"
                        @click="removeEditorMoment(mIdx)"
                        class="p-1.5 rounded-lg text-rose-500 hover:bg-rose-50 transition-colors cursor-pointer"
                        title="Remover momento"
                      >
                        <Trash2 class="w-4 h-4" />
                      </button>
                    </div>
                  </div>

                  <div>
                    <label class="block text-[10.5px] font-bold text-stone-600 uppercase mb-1">
                      Procedimento Didático / Mediação
                      <span class="block text-[10px] font-normal text-stone-500 normal-case mt-0.5">
                        Como o professor conduzirá este momento e mediará a aprendizagem dos estudantes.
                      </span>
                    </label>
                    <textarea
                      v-model="mom.description"
                      rows="2"
                      placeholder="Descreva o procedimento de sala de aula para este momento..."
                      class="w-full bg-white border border-pastel-border p-2.5 rounded-xl text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                    ></textarea>
                  </div>

                  <!-- Lista de Atividades deste Momento -->
                  <div class="space-y-1.5">
                    <div class="flex items-center justify-between">
                      <span class="text-[10.5px] font-bold text-stone-600 uppercase">
                        Atividades Específicas da Etapa
                        <span class="block text-[10px] font-normal text-stone-500 normal-case mt-0.5">
                          Ações práticas, exercícios ou desafios que os alunos realizarão.
                        </span>
                      </span>
                      <button
                        type="button"
                        @click="addActivityToMoment(mom)"
                        class="text-[11px] font-bold text-brand-700 hover:text-brand-900 flex items-center gap-1 cursor-pointer"
                      >
                        <Plus class="w-3 h-3" />
                        <span>Adicionar Atividade</span>
                      </button>
                    </div>
                    <div
                      v-for="(act, aIdx) in mom.activities"
                      :key="aIdx"
                      class="flex items-center gap-2"
                    >
                      <input
                        v-model="act.name"
                        type="text"
                        placeholder="Descreva a atividade..."
                        class="flex-1 bg-white border border-pastel-border px-3 py-1.5 rounded-lg text-xs text-stone-800 focus:outline-none focus:border-brand-500"
                      />
                      <button
                        type="button"
                        @click="removeActivityFromMoment(mom, aIdx)"
                        class="text-rose-500 hover:text-rose-700 p-1 cursor-pointer"
                      >
                        <Trash2 class="w-3.5 h-3.5" />
                      </button>
                    </div>
                  </div>

                  <!-- Adaptações geradas pela JESS para este momento (se houver) -->
                  <div
                    v-if="mom.studentAdaptation"
                    class="p-3 rounded-xl bg-emerald-50/90 border border-emerald-200 space-y-1.5 text-xs"
                  >
                    <div class="flex items-center gap-1.5 text-emerald-900 font-black">
                      <Sparkles class="w-3.5 h-3.5 text-emerald-600" />
                      <span>Adaptação PEI Gerada pela JESS para este Momento:</span>
                    </div>
                    <p class="text-stone-700"><strong>• Acesso e Material:</strong> {{ mom.studentAdaptation.accessAndMaterial }}</p>
                    <p class="text-stone-700"><strong>• Cognitiva e Complexidade:</strong> {{ mom.studentAdaptation.cognitiveAndComplexity }}</p>
                    <p class="text-stone-700"><strong>• Engajamento e Comportamento:</strong> {{ mom.studentAdaptation.engagementAndBehavior }}</p>
                    <p class="text-emerald-900 font-semibold"><strong>• Procedimento Prático:</strong> {{ mom.studentAdaptation.practicalProcedure }}</p>
                  </div>
                </div>
              </div>
              <div v-else class="p-4 rounded-xl bg-pastel-surface/40 border border-dashed border-pastel-border text-center">
                <p class="text-xs text-stone-500">
                  Nenhum momento customizado adicionado ainda. Clique em <strong>"Acrescentar Momento / Atividade"</strong> caso deseje detalhar atividades extras, ou salve diretamente para gerar os momentos padrão deste tipo.
                </p>
              </div>
            </div>

            <!-- ========================================================= -->
            <!-- PERGUNTA FINAL DE CARACTERIZAÇÃO: DESEJA ADAPTAR?         -->
            <!-- ========================================================= -->
            <div class="p-5 rounded-2xl bg-gradient-to-r from-brand-50 via-amber-50/70 to-emerald-50/60 border-2 border-brand-200 space-y-4">
              <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                <div class="flex items-center gap-3">
                  <JessAvatar2D size="sm" badge />
                  <div>
                    <h4 class="font-black text-sm text-stone-900">
                      "Deseja ADAPTAR esse planejamento?"
                    </h4>
                    <p class="text-xs text-stone-600">
                      Digite ou selecione o aluno (com características previamente cadastradas) para que a JESS promova adaptações em cada atividade/momento e gere o documento completo com planejamento e procedimentos.
                    </p>
                  </div>
                </div>

                <div class="flex items-center gap-2 flex-shrink-0">
                  <button
                    type="button"
                    @click="wantsAdaptation = true"
                    :class="[
                      'px-3.5 py-1.5 rounded-xl text-xs font-bold border transition-all cursor-pointer',
                      wantsAdaptation
                        ? 'bg-emerald-600 text-white border-emerald-600 shadow-xs'
                        : 'bg-white text-stone-700 border-pastel-border hover:border-emerald-400'
                    ]"
                  >
                    Sim, Adaptar para Aluno
                  </button>
                  <button
                    type="button"
                    @click="wantsAdaptation = false"
                    :class="[
                      'px-3 py-1.5 rounded-xl text-xs font-bold border transition-all cursor-pointer',
                      !wantsAdaptation
                        ? 'bg-stone-800 text-white border-stone-800'
                        : 'bg-white text-stone-600 border-pastel-border'
                    ]"
                  >
                    Não agora
                  </button>
                </div>
              </div>

              <!-- Datalist com todos os estudantes cadastrados -->
              <datalist id="registered-students-datalist">
                <option v-for="st in students" :key="st.id" :value="st.name">
                  {{ st.name }} ({{ st.inclusiveProfile || (st.hasSpecialNeeds ? 'PEI' : 'Desenvolvimento Regular') }} - {{ st.className || 'Sem Turma' }})
                </option>
              </datalist>

              <div v-if="wantsAdaptation" class="space-y-3 pt-2 border-t border-brand-200/60">
                <div class="grid grid-cols-1 sm:grid-cols-3 gap-2.5">
                  <div class="sm:col-span-2">
                    <label class="block text-[11px] font-bold text-stone-700 uppercase mb-1">
                      Digite ou Selecione o Estudante Cadastrado
                      <span class="block text-[10px] font-normal text-stone-500 normal-case mt-0.5">
                        Selecione um estudante cadastrado no sistema para gerar as adaptações curriculares DUA.
                      </span>
                    </label>
                    <input
                      v-model="adaptationStudentQuery"
                      list="registered-students-datalist"
                      type="text"
                      placeholder="Ex: Lucas Gabriel, ANDREZIN, Beatriz..."
                      class="w-full bg-white border border-brand-300 px-3.5 py-2 rounded-xl text-xs font-semibold text-stone-800 focus:outline-none focus:border-brand-600"
                    />
                  </div>
                  <div class="flex items-end">
                    <button
                      type="button"
                      :disabled="isAdaptingWithAi || !adaptationStudentQuery.trim()"
                      @click="runStudentAdaptationWithAi"
                      class="w-full py-2 px-4 rounded-xl bg-brand-600 hover:bg-brand-700 disabled:opacity-50 text-white text-xs font-bold shadow-sm transition-all flex items-center justify-center gap-1.5 cursor-pointer"
                    >
                      <Sparkles class="w-4 h-4" />
                      <span>{{ isAdaptingWithAi ? 'Gerando Adaptações...' : 'Adaptar Atividades com IA' }}</span>
                    </button>
                  </div>
                </div>

                <!-- Aviso caso o estudante selecionado não tenha informações de PEI suficientes -->
                <div
                  v-if="adaptationStudentQuery.trim() && matchedStudentPreview && !hasSufficientPeiCharacteristics(matchedStudentPreview)"
                  class="p-3.5 rounded-xl bg-rose-50 border border-rose-300 text-rose-800 text-xs font-semibold flex items-center gap-2"
                >
                  <AlertCircle class="w-4 h-4 text-rose-600 flex-shrink-0" />
                  <span>esse aluno não possuí informações suficientes para que possamos realizar o pei</span>
                </div>

                <!-- Preview das Características Previamente Cadastradas do Aluno -->
                <div
                  v-else-if="matchedStudentPreview && hasSufficientPeiCharacteristics(matchedStudentPreview)"
                  class="p-3.5 rounded-xl bg-white border border-emerald-200 space-y-1.5 text-xs"
                >
                  <div class="flex items-center justify-between">
                    <span class="font-black text-emerald-900">
                       Aluno Identificado: {{ matchedStudentPreview.name }} ({{ matchedStudentPreview.className || 'Turma Cadastrada' }})
                    </span>
                    <span class="text-[10.5px] font-bold px-2 py-0.5 rounded-full bg-emerald-100 text-emerald-800">
                      {{ matchedStudentPreview.inclusiveProfile }}
                    </span>
                  </div>
                  <p class="text-[11px] text-stone-600">
                    <strong>Barreiras Cadastradas:</strong> {{ (matchedStudentPreview.peiDetails?.barriers || []).join('; ') || 'Mapeadas no protocolo PEI' }}
                  </p>
                  <p class="text-[11px] text-stone-600">
                    <strong>Tecnologias Assistivas:</strong> {{ (matchedStudentPreview.peiDetails?.assistiveTech || []).join(', ') || 'Recursos de acessibilidade' }}
                  </p>
                </div>

                <!-- Documento Completo Consolidado (Planejamento + Procedimentos + Adaptações) -->
                <div
                  v-if="adaptationResult"
                  class="p-4 rounded-2xl bg-white border-2 border-emerald-300 space-y-3 shadow-soft"
                >
                  <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2 border-b border-pastel-border pb-2.5">
                    <div class="flex items-center gap-2 text-emerald-900">
                      <Sparkles class="w-4 h-4 text-emerald-600" />
                      <h5 class="font-black text-xs uppercase tracking-wider">
                        Documento Completo: Planejamento + Procedimentos + Adaptações ({{ adaptationResult.student?.name }})
                      </h5>
                    </div>
                    <button
                      type="button"
                      @click="copyCompleteDocument"
                      class="px-3 py-1 rounded-lg bg-emerald-100 hover:bg-emerald-200 text-emerald-900 text-[11px] font-bold cursor-pointer transition-colors"
                    >
                      Copiar Documento Completo
                    </button>
                  </div>

                  <p class="text-xs text-stone-700 leading-relaxed bg-emerald-50/60 p-3 rounded-xl border border-emerald-200">
                    {{ adaptationResult.adaptationSummary }}
                  </p>

                  <pre class="text-xs text-stone-800 whitespace-pre-wrap font-sans bg-pastel-surface/50 p-4 rounded-xl border border-pastel-border max-h-96 overflow-y-auto leading-relaxed">{{ adaptationResult.completeDocumentMarkdown || adaptationResult.bnccDecodingAndProcedures }}</pre>
                </div>
              </div>
            </div>

            <div class="pt-3 flex items-center justify-between gap-3 border-t border-pastel-border/70">
              <button
                type="button"
                @click="fillExampleForCurrentType"
                class="px-3.5 py-2 rounded-xl bg-pastel-surface hover:bg-brand-50 text-stone-700 hover:text-brand-700 border border-pastel-border text-xs font-bold transition-all cursor-pointer"
              >
                Preencher Exemplo Guiado
              </button>

              <button
                type="submit"
                class="px-5 py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white text-xs font-bold shadow-md shadow-emerald-600/25 transition-all flex items-center gap-2 cursor-pointer"
              >
                <Check class="w-4 h-4" />
                <span>Salvar {{ currentPlanTypeData?.title }}</span>
              </button>
            </div>
          </form>
        </div>

        <!-- Coluna Lateral: Planos Deste Tipo Criados + Resumo dos Campos Únicos -->
        <div class="space-y-4">
          <div class="bg-white p-5 rounded-2xl border border-pastel-border shadow-soft space-y-4">
            <div class="flex items-center justify-between">
              <div>
                <h3 class="font-black text-sm text-stone-900">Planos Deste Tipo Criados</h3>
                <p class="text-[11px] text-pastel-muted">{{ currentPlanTypeData?.title }}</p>
              </div>
              <span class="text-xs font-black px-2.5 py-0.5 rounded-full bg-brand-100 text-brand-800">
                {{ filteredPlansByType.length }}
              </span>
            </div>

            <div v-if="filteredPlansByType.length > 0" class="space-y-3">
              <div
                v-for="p in filteredPlansByType"
                :key="p.id"
                class="p-3.5 rounded-xl border border-pastel-border bg-pastel-surface/40 hover:border-brand-300 hover:bg-white hover:shadow-soft transition-all space-y-2"
              >
                <div class="flex items-center justify-between gap-2">
                  <span class="text-[10px] font-bold px-2 py-0.5 rounded bg-brand-100 text-brand-800 truncate">
                    {{ p.classTarget || p.className || 'Turma Regular' }}
                  </span>
                  <router-link
                    :to="'/planejar/estudio/' + (p.id || 'plan-01')"
                    class="text-[10.5px] font-bold text-brand-600 hover:text-brand-800 flex items-center gap-1 flex-shrink-0"
                  >
                    <span>Abrir no Estúdio</span>
                    <ArrowRight class="w-3 h-3" />
                  </router-link>
                </div>

                <div>
                  <h4 class="text-xs font-black text-stone-900 leading-snug">{{ p.title }}</h4>
                  <p class="text-[11px] text-stone-500 mt-0.5">
                    {{ p.subject }} &bull; {{ p.period || '2026' }} &bull; BNCC: {{ p.bncc }}
                  </p>
                </div>

                <!-- Preview dos Campos Específicos salvos -->
                <div
                  v-if="p.customFields && Object.keys(p.customFields).length > 0"
                  class="pt-2 border-t border-pastel-border/60 space-y-1"
                >
                  <div
                    v-for="(item, idx) in getHighlightFieldsForPlan(p).slice(0, 2)"
                    :key="idx"
                    class="text-[10.5px] text-stone-600 bg-white/80 px-2.5 py-1.5 rounded-lg border border-stone-200/70 line-clamp-2"
                  >
                    <span class="font-bold text-stone-800">{{ item.label }}:</span> {{ item.value }}
                  </div>
                </div>
              </div>
            </div>

            <div v-else class="text-center py-6 bg-pastel-surface/30 rounded-xl border border-dashed border-pastel-border space-y-1">
              <p class="text-xs font-bold text-stone-600">Nenhum plano deste tipo ainda.</p>
              <p class="text-[11px] text-pastel-muted px-3">
                Use o formulário ao lado ou clique em "Preencher Exemplo Guiado" para criar o primeiro {{ currentPlanTypeData?.title }}.
              </p>
            </div>
          </div>

          <!-- Checklist de Campos Exclusivos do Tipo Selecionado -->
          <div
            v-if="currentPlanTypeData"
            class="bg-pastel-sand/70 p-5 rounded-2xl border border-brand-200/70 space-y-3"
          >
            <h4 class="text-xs font-black uppercase tracking-wider text-stone-900 flex items-center gap-1.5">
              <Check class="w-4 h-4 text-emerald-600" />
              <span>O que contém este tipo</span>
            </h4>
            <ul class="space-y-2">
              <li
                v-for="(item, i) in currentPlanTypeData.containsList"
                :key="i"
                class="flex items-start gap-2 text-xs text-stone-700 leading-relaxed"
              >
                <span class="w-1.5 h-1.5 rounded-full bg-brand-500 mt-1.5 flex-shrink-0"></span>
                <span>{{ item }}</span>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>

    <div v-else-if="activeTab === 'ged'" class="space-y-6">
      <div class="bg-white p-6 rounded-2xl border border-pastel-border shadow-soft space-y-5">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-pastel-border/70 pb-4">
          <div>
            <h3 class="font-black text-base text-stone-900">Central GED & Repositório de Modelos</h3>
            <p class="text-xs text-pastel-muted">Armazene e consulte modelos de planejamento, roteiros DUA e fichas de relatório</p>
          </div>

          <div class="flex items-center gap-2 flex-wrap">
            <router-link
              to="/ged"
              class="px-3 py-1.5 rounded-xl bg-gradient-to-r from-brand-500 to-amber-500 hover:from-brand-600 hover:to-amber-600 text-white text-xs font-bold transition-all shadow-xs flex items-center gap-1.5"
            >
              <FolderArchive class="w-3.5 h-3.5" />
              <span>Abrir Central GED Completa</span>
            </router-link>
            <button
              v-for="cat in gedCategories"
              :key="cat"
              @click="selectedGedCategory = cat"
              :class="[
                'px-3 py-1.5 rounded-xl text-xs font-bold transition-all',
                selectedGedCategory === cat
                  ? 'bg-brand-500 text-white shadow-xs'
                  : 'bg-pastel-surface text-stone-600 hover:bg-stone-100'
              ]"
            >
              {{ cat }}
            </button>
          </div>
        </div>

        <div
          @dragover.prevent="isGedDragging = true"
          @dragleave.prevent="isGedDragging = false"
          @drop.prevent="handleGedDrop"
          :class="[
            'border-2 border-dashed rounded-2xl p-6 text-center transition-all cursor-pointer flex flex-col items-center justify-center gap-2',
            isGedDragging
              ? 'border-brand-500 bg-brand-50/80 scale-[1.01]'
              : 'border-pastel-border bg-pastel-surface/40 hover:border-brand-300 hover:bg-pastel-surface'
          ]"
        >
          <input
            ref="gedFileInputRef"
            type="file"
            accept=".docx,.pdf"
            class="hidden"
            @change="handleGedSelect"
          />
          <div class="w-12 h-12 rounded-2xl bg-brand-100 text-brand-600 flex items-center justify-center">
            <UploadCloud class="w-6 h-6" />
          </div>
          <div>
            <p class="text-xs font-bold text-stone-800">
              Adicionar Novo Modelo ao Repositório
            </p>
            <p class="text-[11px] text-pastel-muted mt-0.5">
              Formatos suportados: .DOCX e .PDF (Roteiros, modelos de aula, PEI e relatórios)
            </p>
          </div>
          <button
            type="button"
            @click="$refs.gedFileInputRef.click()"
            class="mt-1 px-3.5 py-1.5 rounded-xl bg-brand-500 hover:bg-brand-600 text-white text-xs font-bold shadow-xs transition-all"
          >
            Selecionar Arquivo
          </button>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          <div
            v-for="file in filteredGedFiles"
            :key="file.id"
            class="p-4 rounded-2xl border border-pastel-border bg-white shadow-soft hover:border-brand-300 transition-all flex flex-col justify-between space-y-3 group"
          >
            <div class="flex items-start justify-between gap-3">
              <div class="flex items-center gap-3">
                <div :class="['w-10 h-10 rounded-xl flex items-center justify-center flex-shrink-0', file.extension === 'pdf' ? 'bg-rose-50 text-rose-600' : 'bg-blue-50 text-blue-600']">
                  <FileText class="w-5 h-5" />
                </div>
                <div>
                  <h4 class="text-xs font-black text-stone-900 group-hover:text-brand-600 transition-colors">
                    {{ file.title }}
                  </h4>
                  <p class="text-[10.5px] text-stone-400 mt-0.5">
                    {{ file.extension.toUpperCase() }} &bull; {{ file.size }} &bull; {{ file.category }}
                  </p>
                </div>
              </div>
            </div>

            <p class="text-[11px] text-stone-600 line-clamp-2">
              {{ file.description }}
            </p>

            <div class="pt-3 border-t border-pastel-border/60 flex items-center justify-between">
              <span class="text-[10px] font-bold text-stone-400">
                Enviado em {{ file.date }}
              </span>
              <button
                @click="downloadSimulated(file)"
                class="px-2.5 py-1 rounded-lg bg-pastel-surface hover:bg-brand-50 text-stone-700 hover:text-brand-700 text-xs font-bold border border-pastel-border transition-colors flex items-center gap-1"
              >
                <Download class="w-3.5 h-3.5" />
                <span>Baixar</span>
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- =================================================================== -->
    <!-- MODAL: VINCULAR TURMA AO PLANEJAMENTO IMPORTADO DE MODELO           -->
    <!-- =================================================================== -->
    <div
      v-if="isModelClassModalOpen"
      class="fixed inset-0 bg-stone-900/50 backdrop-blur-xs z-50 flex items-center justify-center p-4 overflow-y-auto"
    >
      <div class="bg-white rounded-3xl border border-pastel-border shadow-2xl max-w-lg w-full p-6 space-y-4 animate-in fade-in zoom-in-95 duration-200">
        <div class="flex items-center justify-between border-b border-pastel-border pb-3">
          <div class="flex items-center gap-2.5">
            <div class="w-8 h-8 rounded-xl bg-brand-100 text-brand-700 flex items-center justify-center">
              <Users class="w-4 h-4" />
            </div>
            <div>
              <h3 class="text-sm font-black text-stone-900">Vincular Turma ao Planejamento</h3>
              <p class="text-[11px] text-pastel-muted">Planejamento importado a partir de modelo</p>
            </div>
          </div>
          <button
            @click="isModelClassModalOpen = false"
            class="p-1.5 rounded-xl text-stone-400 hover:text-stone-700 cursor-pointer"
          >
            <X class="w-4 h-4" />
          </button>
        </div>

        <div class="space-y-3">
          <p class="text-xs text-stone-700 leading-relaxed">
            Selecione a turma à qual este planejamento do modelo será vinculado ou opte por vincular posteriormente no estúdio:
          </p>

          <!-- Caso existam turmas cadastradas -->
          <div v-if="registeredClasses.length > 0" class="space-y-2 max-h-60 overflow-y-auto pr-1">
            <label class="block text-[11px] font-bold text-stone-600 uppercase tracking-wider">
              Turmas Cadastradas Disponíveis
            </label>

            <div
              v-for="cls in registeredClasses"
              :key="cls.id"
              @click="modelBindingChoice = cls.id"
              :class="[
                'p-3 rounded-xl border transition-all cursor-pointer flex items-center justify-between gap-3',
                modelBindingChoice === cls.id
                  ? 'bg-brand-50/80 border-brand-500 ring-2 ring-brand-400/30'
                  : 'bg-pastel-surface/60 border-pastel-border hover:bg-stone-50'
              ]"
            >
              <div class="space-y-0.5">
                <span class="text-xs font-bold text-stone-900 block">
                  {{ cls.name }} - {{ cls.shift }}
                </span>
                <span class="text-[10.5px] text-stone-500 block">
                  Série/Ano: {{ cls.grade }} • Sala: {{ cls.room || 'Principal' }}
                </span>
              </div>
              <input
                type="radio"
                name="modelClassRadio"
                :value="cls.id"
                v-model="modelBindingChoice"
                class="accent-brand-600 w-4 h-4"
              />
            </div>

            <!-- Opção de Vincular Posteriormente -->
            <div
              @click="modelBindingChoice = 'postponed'"
              :class="[
                'p-3 rounded-xl border transition-all cursor-pointer flex items-center justify-between gap-3 mt-2',
                modelBindingChoice === 'postponed'
                  ? 'bg-amber-50/80 border-amber-500 ring-2 ring-amber-400/30'
                  : 'bg-pastel-surface/40 border-dashed border-stone-300 hover:bg-stone-50'
              ]"
            >
              <div class="space-y-0.5">
                <span class="text-xs font-bold text-amber-900 block flex items-center gap-1.5">
                  <BookmarkPlus class="w-3.5 h-3.5 text-amber-600" />
                  <span>Vincular turma posteriormente no estúdio</span>
                </span>
                <span class="text-[10.5px] text-stone-500 block">
                  Salva o planejamento sem turma fixa e permite definir a turma a qualquer momento no Estúdio Pedagógico.
                </span>
              </div>
              <input
                type="radio"
                name="modelClassRadio"
                value="postponed"
                v-model="modelBindingChoice"
                class="accent-amber-600 w-4 h-4"
              />
            </div>
          </div>

          <!-- Caso NÃO existam turmas cadastradas -->
          <div v-else class="space-y-3">
            <div class="p-3.5 rounded-2xl bg-amber-50 border border-amber-200 text-xs text-amber-900 space-y-1">
              <span class="font-bold block flex items-center gap-1.5">
                <Info class="w-4 h-4 text-amber-700 flex-shrink-0" />
                <span>Nenhuma turma cadastrada encontrada</span>
              </span>
              <p class="text-[11.5px] text-amber-800 leading-relaxed">
                Você ainda não cadastrou turmas na plataforma. Conforme o fluxo do sistema, o planejamento será salvo na opção <strong>"Vincular turma posteriormente no estúdio"</strong>.
              </p>
            </div>

            <div class="p-3.5 rounded-xl bg-pastel-surface/80 border border-pastel-border flex items-center justify-between">
              <div>
                <span class="text-xs font-bold text-stone-900 block">
                  Vincular turma posteriormente no estúdio
                </span>
                <span class="text-[10.5px] text-stone-500">
                  Opção padrão ativada automaticamente.
                </span>
              </div>
              <Check class="w-4 h-4 text-emerald-600" />
            </div>
          </div>
        </div>

        <div class="pt-3 border-t border-pastel-border flex items-center justify-end gap-2">
          <button
            type="button"
            @click="isModelClassModalOpen = false"
            class="px-4 py-2 text-xs font-bold text-stone-600 rounded-xl hover:bg-stone-50 cursor-pointer"
          >
            Cancelar
          </button>
          <button
            type="button"
            @click="confirmModelClassBindingAndSave"
            class="px-5 py-2 bg-emerald-600 hover:bg-emerald-700 active:scale-95 text-white font-bold text-xs rounded-xl shadow-md shadow-emerald-600/20 cursor-pointer transition-all flex items-center gap-1.5"
          >
            <Check class="w-4 h-4" />
            <span>Confirmar e Salvar</span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import JessAvatar2D from '../components/JessAvatar2D.vue'
import {
  Layers,
  FolderArchive,
  Calendar,
  CalendarDays,
  CalendarRange,
  UserCheck,
  BookOpen,
  Check,
  UploadCloud,
  FileText,
  Download,
  ArrowRight,
  Info,
  Compass,
  Sparkles,
  Plus,
  Trash2,
  AlertCircle,
  Users,
  X,
  BookmarkPlus
} from 'lucide-vue-next'
import { planejamentosApi, gedApi, turmasApi, iaApi } from '../services/api'
import { useStudents } from '../composables/useStudents'
import { useModalDialog } from '../composables/useModalDialog'
import { useAuth } from '../composables/useAuth'

const { students, peiStudents, fetchStudents } = useStudents()
const { alertSuccess, alertDanger, alertWarning, alertInfo } = useModalDialog()
const { currentUser } = useAuth()
const registeredClasses = ref([])

const isModelClassModalOpen = ref(false)
const modelBindingChoice = ref('postponed')

const activeTab = ref('tipos')
const selectedType = ref('anual')
const planningFlow = ref('zero') // 'modelo' | 'zero'
const editorOpened = ref(true)

const isModelDragging = ref(false)
const modelFileInputRef = ref(null)
const isParsingModel = ref(false)
const parsedModelReport = ref(null)

const isDecodingBncc = ref(false)
const bnccDecodedResult = ref(null)

const editorMoments = ref([])
const wantsAdaptation = ref(false)
const adaptationStudentQuery = ref('')
const isAdaptingWithAi = ref(false)
const adaptationResult = ref(null)

const isGedDragging = ref(false)
const gedFileInputRef = ref(null)
const selectedGedCategory = ref('Todos')

const gedCategories = ['Todos', 'Modelos PEI', 'Roteiros DUA', 'Relatórios AEE']

function findStudent(queryOrTarget) {
  if (!queryOrTarget) return null
  const q = String(queryOrTarget).trim().toLowerCase()
  const clean = q
    .replace(/^individual\s*\(/i, '')
    .replace(/\s*-\s*(pei|geral)\)$/i, '')
    .split(' - ')[0]
    .trim()

  return (
    students.value.find(s => {
      const name = (s.name || '').toLowerCase()
      return (
        name === q ||
        name === clean ||
        (clean.length >= 3 && name.includes(clean)) ||
        (clean.length >= 3 && q.includes(name)) ||
        String(s.id).toLowerCase() === q ||
        String(s.numericId) === q
      )
    }) || null
  )
}

function hasSufficientPeiCharacteristics(student) {
  if (!student) return false

  const hasSpecial = Boolean(
    student.hasSpecialNeeds ||
    student.isPei ||
    student.possui_necessidades_especificas
  )

  const profile = String(student.inclusiveProfile || '').trim().toLowerCase()
  const isTypical =
    !profile ||
    profile === 'desenvolvimento típico' ||
    profile === 'regular' ||
    profile === 'típico'

  const pei = student.peiDetails || {}

  const hasBarriers =
    (Array.isArray(pei.barriers) && pei.barriers.length > 0) ||
    (Array.isArray(student.barriers) && student.barriers.length > 0) ||
    Boolean(student.peiBarriers && String(student.peiBarriers).trim())

  const hasAssistive =
    (Array.isArray(pei.assistiveTech) && pei.assistiveTech.length > 0) ||
    (Array.isArray(student.assistiveTech) && student.assistiveTech.length > 0) ||
    Boolean(student.peiAssistive && String(student.peiAssistive).trim())

  const cidStr = String(
    pei.cid || student.cid || student.peiCid || student.cid_codigo || ''
  ).trim().toLowerCase()
  const hasCid = Boolean(
    cidStr &&
    !cidStr.includes('em avaliação') &&
    !cidStr.includes('não informado') &&
    cidStr.length > 1
  )

  const hasAdaptations = Boolean(
    (pei.adaptations &&
      (pei.adaptations.methodology ||
        pei.adaptations.evaluation ||
        pei.adaptations.accessibility)) ||
    (student.peiSkills && String(student.peiSkills).trim())
  )

  const hasPeiRecord = Boolean(student.peiId || student.pei_id)

  if (!hasSpecial && isTypical && !hasBarriers && !hasAssistive && !hasCid && !hasAdaptations && !hasPeiRecord) {
    return false
  }

  return Boolean(hasBarriers || hasAssistive || hasCid || hasAdaptations || (!isTypical && hasSpecial))
}

const targetStudentWarning = computed(() => {
  if (selectedType.value !== 'pei' && !wantsAdaptation.value) return ''
  const q = adaptationStudentQuery.value.trim() || activePlanForm.value.classTarget
  if (!q) return ''
  const st = findStudent(q)
  if (!st) return ''
  if (!hasSufficientPeiCharacteristics(st)) {
    return 'esse aluno não possuí informações suficientes para que possamos realizar o pei'
  }
  return ''
})

const matchedStudentPreview = computed(() => {
  const q = adaptationStudentQuery.value.trim().toLowerCase()
  if (!q) return null
  return findStudent(q)
})

const planningTypes = [
  {
    id: 'anual',
    dbType: 'Anual',
    aliases: ['anual'],
    title: 'Planejamento Anual',
    subtitle: 'A Visão Macro',
    whatIs: 'É o mapa geral do ano letivo. Define as grandes metas, as competências que devem ser desenvolvidas até o final do ano e garante que o trabalho do professor esteja alinhado com as diretrizes nacionais e da escola.',
    howToBuild: 'Deve ser construído antes do início do ano letivo com a BNCC, o calendário escolar (dias letivos e feriados) e o Projeto Político Pedagógico (PPP) da escola, distribuindo os grandes blocos de conteúdo ao longo dos meses com margem de flexibilidade para imprevistos.',
    tag: 'Mapa do Ano Letivo',
    titlePlaceholder: 'Ex: Planejamento Anual de Ciências da Natureza - 5º Ano',
    periodPlaceholder: 'Ex: Ano Letivo 2026 (200 dias letivos)',
    icon: CalendarRange,
    colorClass: 'bg-brand-100 text-brand-700',
    containsList: [
      'Identificação (escola, professor, disciplina, ano/série).',
      'Objetivos gerais da disciplina para o ano.',
      'Competências e Habilidades (geralmente baseadas na BNCC).',
      'Conteúdos programáticos divididos em eixos temáticos.',
      'Metodologia geral (como o professor pretende ensinar ao longo do ano).',
      'Sistema geral de avaliação (formativa, somativa, diagnóstica).',
      'Referências bibliográficas.'
    ]
  },
  {
    id: 'bimestral_trimestral',
    dbType: 'Bimestral / Trimestral',
    aliases: ['bimestral / trimestral', 'bimestral', 'trimestral'],
    title: 'Bimestral ou Trimestral',
    subtitle: 'O Recorte Tático',
    whatIs: 'É a divisão do planejamento anual em ciclos de avaliação. Ele estabelece o ritmo de ensino para um período de 2 a 3 meses.',
    howToBuild: 'O professor recorta as habilidades do Plano Anual previstas para aquele período, analisa o calendário exato do bimestre/trimestre e distribui os conteúdos pelas semanas úteis, definindo estratégias de avaliação contínua e datas de provas ou trabalhos.',
    tag: 'Ciclo de 2 a 3 Meses',
    titlePlaceholder: 'Ex: Recorte Tático 1º Bimestre - Frações, Biomas ou Leitura',
    periodPlaceholder: 'Ex: 1º Bimestre (Fevereiro a Abril)',
    icon: CalendarDays,
    colorClass: 'bg-amber-100 text-amber-700',
    containsList: [
      'Objetivos específicos para o bimestre/trimestre.',
      'Detalhamento dos conteúdos que serão abordados.',
      'Cronograma básico de distribuição das aulas pelas semanas úteis.',
      'Estratégias metodológicas específicas para os temas do período.',
      'Instrumentos e datas de avaliação (provas, seminários, trabalhos, relatórios).',
      'Critérios de avaliação (o que será cobrado e com qual peso).'
    ]
  },
  {
    id: 'mensal_semanal',
    dbType: 'Mensal / Semanal',
    aliases: ['mensal / semanal', 'mensal', 'semanal'],
    title: 'Mensal e Semanal',
    subtitle: 'A Rotina e a Operação',
    whatIs: 'É a organização de curto prazo. O planejamento semanal define o que vai acontecer na carga horária daquela semana específica, ajustando o ritmo conforme o aprendizado real da turma.',
    howToBuild: 'Feito de forma contínua durante o ano (nas horas-atividade). Olha-se para o plano bimestral e quebra-se o conteúdo em blocos de aulas. Se a turma teve dificuldade na semana anterior, a semana atual inclui uma revisão.',
    tag: 'Curto Prazo & Rotina',
    titlePlaceholder: 'Ex: Rotina Semanal - Semana 4 (Ecossistemas e Teia Alimentar)',
    periodPlaceholder: 'Ex: Março - Semana 4 (5 aulas)',
    icon: Calendar,
    colorClass: 'bg-orange-100 text-orange-700',
    containsList: [
      'Divisão exata de conteúdos por dia da semana e por turma.',
      'Adaptação e revisão caso a turma tenha tido dificuldade na semana anterior.',
      'Páginas de livros didáticos, apostilas ou textos de apoio que serão usados.',
      'Tarefas de casa ou atividades extraclasse.',
      'Previsão de recursos físicos (reservar laboratório, quadra, projetor ou cópias na secretaria).'
    ]
  },
  {
    id: 'diario',
    dbType: 'Diario / Plano de Aula',
    aliases: ['diario / plano de aula', 'diario', 'plano de aula', 'semanario'],
    title: 'Diário / Plano de Aula',
    subtitle: 'O Passo a Passo',
    whatIs: 'É o roteiro milimetrado de uma única aula. É o guia de sobrevivência do professor dentro de sala, garantindo que o tempo seja otimizado e o objetivo daquela aula seja alcançado.',
    howToBuild: 'Parte de um objetivo muito claro: "O que o aluno deve ser capaz de fazer/entender ao final destes 50 minutos?". A partir daí, divide a aula em momentos: engajamento inicial, desenvolvimento (explicação e prática) e fechamento (sistematização).',
    tag: 'Roteiro de 1 Aula',
    titlePlaceholder: 'Ex: Plano de Aula: Características do Relevo Brasileiro',
    periodPlaceholder: 'Ex: Aula Única (50 minutos)',
    icon: BookOpen,
    colorClass: 'bg-rose-100 text-rose-700',
    containsList: [
      'Tema específico da aula.',
      'Objetivo de aprendizagem (ex: "Identificar as características do relevo brasileiro").',
      'Tempo estimado para cada etapa da aula (Cronograma interno).',
      'Passo a passo metodológico (Introdução, Desenvolvimento e Conclusão da aula).',
      'Recursos didáticos (links de vídeos, slides, jogos, mapas, folhas impressas).',
      'Avaliação da aula (checagem rápida no fim da aula ou exercício curto).'
    ]
  },
  {
    id: 'pei',
    dbType: 'PEI',
    aliases: ['pei'],
    title: 'PEI - Individualizado',
    subtitle: 'A Adaptação Inclusiva',
    whatIs: 'Instrumento voltado exclusivamente para alunos da Educação Especial (deficiência, TEA ou Altas Habilidades/Superdotação). Não substitui o plano da turma, mas cria um currículo flexibilizado e adaptado para aquele estudante.',
    howToBuild: 'Construído de forma colaborativa entre professor regente, professor do AEE, coordenação pedagógica, família e profissionais de saúde. Inicia-se com avaliação diagnóstica cuidadosa do que o aluno já sabe, suas barreiras, interesses e potencialidades.',
    tag: 'Educação Especial',
    titlePlaceholder: 'Ex: PEI Colaborativo - Adaptação Curricular (Lucas Gabriel)',
    periodPlaceholder: 'Ex: Vigência 2026 - Revisão Bimestral',
    icon: UserCheck,
    colorClass: 'bg-emerald-100 text-emerald-700',
    containsList: [
      'Dados e Histórico: Identificação do aluno, laudos médicos, histórico escolar e contexto familiar.',
      'Avaliação Inicial (Linha de Base): Habilidades cognitivas, motoras, sociais e comunicativas.',
      'Objetivos Individuais: Metas de curto, médio e longo prazo (adaptações de pequeno ou grande porte).',
      'Metodologias Adaptadas: Material concreto, comunicação alternativa (CAA) e rotinas visuais.',
      'Tecnologia Assistiva: Engrossador de lápis, pranchas, tablets, softwares de leitura de tela.',
      'Critérios de Avaliação Específicos: Medido pelo próprio progresso em relação às metas do PEI.',
      'Cronograma de Revisão: Datas bimestrais ou semestrais para reavaliação pela equipe.'
    ]
  }
]

const plansList = ref([])

const activePlanForm = ref({
  title: '',
  classTarget: '',
  subject: 'Ciências da Natureza',
  period: 'Ano Letivo 2026',
  bncc: ''
})

function createEmptyCustomFields() {
  return {
    // 1. Anual
    identificacao: '',
    objetivosGerais: '',
    competenciasBncc: '',
    conteudosEixos: '',
    metodologiaGeral: '',
    sistemaAvaliacao: '',
    referenciasBibliograficas: '',
    // 2. Bimestral / Trimestral
    objetivosEspecificos: '',
    detalhamentoConteudos: '',
    cronogramaSemanas: '',
    estrategiasMetodologicas: '',
    instrumentosAvaliacao: '',
    criteriosPesosAvaliacao: '',
    // 3. Mensal / Semanal
    divisaoSemanalConteudos: '',
    revisaoAjusteRitmo: '',
    materiaisLivrosPaginas: '',
    tarefasExtraclasse: '',
    previsaoRecursosFisicos: '',
    // 4. Diário / Plano de Aula
    objetivoAprendizagem: '',
    cronogramaInternoTempo: '',
    passoIntroducao: '',
    passoDesenvolvimento: '',
    passoConclusao: '',
    recursosDidaticos: '',
    avaliacaoRapidaAula: '',
    // 5. PEI
    equipeColaborativa: '',
    dadosHistoricoAluno: '',
    avaliacaoLinhaBase: '',
    objetivosIndividuaisPorte: '',
    metodologiasAdaptadas: '',
    tecnologiaAssistiva: '',
    criteriosAvaliacaoPei: '',
    cronogramaRevisaoPei: ''
  }
}

const customFields = ref(createEmptyCustomFields())

const currentPlanTypeData = computed(() => {
  return planningTypes.find(t => t.id === selectedType.value)
})

function matchesPlanType(planTypeObj, rawType) {
  const normalized = (rawType || '').toLowerCase().trim()
  if (!normalized) return planTypeObj.id === 'mensal_semanal'
  return planTypeObj.aliases.includes(normalized)
}

function getCountForType(planTypeObj) {
  return plansList.value.filter(p => matchesPlanType(planTypeObj, p.type)).length
}

const filteredPlansByType = computed(() => {
  const pt = currentPlanTypeData.value
  if (!pt) return []
  return plansList.value.filter(p => matchesPlanType(pt, p.type))
})

function choosePlanningFlow(flow) {
  planningFlow.value = flow
  if (flow === 'zero') {
    parsedModelReport.value = null
    editorOpened.value = true
    resetFormToZero(selectedType.value)
  } else {
    editorOpened.value = Boolean(parsedModelReport.value)
  }
}

function handleSelectTypeCard(typeId) {
  if (planningFlow.value === 'zero') {
    resetFormToZero(typeId)
    editorOpened.value = true
  } else {
    selectPlanningType(typeId)
    editorOpened.value = true
  }
}

function resetFormToZero(typeId) {
  selectedType.value = typeId
  activePlanForm.value.title = ''
  activePlanForm.value.bncc = ''
  activePlanForm.value.period = ''
  customFields.value = createEmptyCustomFields()
  editorMoments.value = []
  bnccDecodedResult.value = null
  adaptationResult.value = null
  wantsAdaptation.value = typeId === 'pei'

  if (typeId === 'pei' && students.value.length > 0) {
    const firstStudent = students.value[0]
    activePlanForm.value.classTarget = `Individual (${firstStudent.name} - ${firstStudent.hasSpecialNeeds ? 'PEI' : 'Geral'})`
    adaptationStudentQuery.value = firstStudent.name
  } else if (registeredClasses.value.length > 0) {
    activePlanForm.value.classTarget = `${registeredClasses.value[0].name} - ${registeredClasses.value[0].shift}`
  }
}

function selectPlanningType(typeId) {
  selectedType.value = typeId
  if (typeId === 'anual') {
    activePlanForm.value.period = 'Ano Letivo 2026'
    const teacher = currentUser.value?.name || 'Profa. Regente'
    if (!customFields.value.identificacao) {
      customFields.value.identificacao = `Escola Municipal Paulo Freire | ${teacher} | ${activePlanForm.value.subject} | ${activePlanForm.value.classTarget || '5º Ano A'}`
    }
  } else if (typeId === 'bimestral_trimestral') {
    activePlanForm.value.period = '1º Bimestre (Fev - Abr)'
  } else if (typeId === 'mensal_semanal') {
    activePlanForm.value.period = '1º Bimestre - Semana 4'
  } else if (typeId === 'diario') {
    activePlanForm.value.period = 'Aula de 50 minutos'
  } else if (typeId === 'pei') {
    activePlanForm.value.period = 'Vigência 2026 - Revisão Bimestral'
    wantsAdaptation.value = true
    if (students.value.length > 0 && !activePlanForm.value.classTarget.startsWith('Individual')) {
      const firstStudent = students.value[0]
      activePlanForm.value.classTarget = `Individual (${firstStudent.name} - ${firstStudent.hasSpecialNeeds ? 'PEI' : 'Geral'})`
      adaptationStudentQuery.value = firstStudent.name
      handleTargetChange()
    }
  }
}

function handleTargetChange() {
  const target = activePlanForm.value.classTarget
  const matchedStudent = findStudent(target)
  if (matchedStudent) {
    adaptationStudentQuery.value = matchedStudent.name
    if (selectedType.value === 'pei') {
      const teacher = currentUser.value?.name || 'Profa. Regente'
      customFields.value.equipeColaborativa = `${teacher} (Regente), Especialista AEE, Coordenação Pedagógica, Família (${matchedStudent.guardian || 'Responsável'}) e Equipe de Saúde`
      customFields.value.dadosHistoricoAluno = `${matchedStudent.name} (${matchedStudent.className || 'Turma Cadastrada'}). Perfil Inclusivo: ${matchedStudent.inclusiveProfile || (matchedStudent.hasSpecialNeeds ? 'Educação Especial' : 'Desenvolvimento Regular')}. CID: ${matchedStudent.peiDetails?.cid || 'Em acompanhamento'}.`
      const barriers = (matchedStudent.peiDetails?.barriers || []).join('; ')
      if (barriers) {
        customFields.value.avaliacaoLinhaBase = `Barreiras mapeadas: ${barriers}. Apresenta potencialidades em atividades mediadas com recursos visuais e práticos.`
      }
      const techs = (matchedStudent.peiDetails?.assistiveTech || []).join(', ')
      if (techs) {
        customFields.value.tecnologiaAssistiva = techs
      }
      if (matchedStudent.peiDetails?.adaptations?.methodology) {
        customFields.value.metodologiasAdaptadas = matchedStudent.peiDetails.adaptations.methodology
      }
    }
  }
}

function addEditorMoment() {
  editorMoments.value.push({
    id: 'mom-' + Date.now() + '-' + editorMoments.value.length,
    title: `Momento ${editorMoments.value.length + 1}: Atividade Didática`,
    duration: '20 min',
    type: 'Atividade Pratica',
    description: '',
    activities: [{ name: '', completed: false }],
    exercises: [],
    agendaRequests: []
  })
}

function removeEditorMoment(index) {
  editorMoments.value.splice(index, 1)
}

function addActivityToMoment(moment) {
  if (!moment.activities) moment.activities = []
  moment.activities.push({ name: '', completed: false })
}

function removeActivityFromMoment(moment, actIdx) {
  moment.activities.splice(actIdx, 1)
}

function handleModelFileDrop(e) {
  isModelDragging.value = false
  const file = e.dataTransfer?.files?.[0]
  if (file) processModelDocument(file)
}

function handleModelFileSelect(e) {
  const file = e.target?.files?.[0]
  if (file) processModelDocument(file)
}

async function processModelDocument(file) {
  const ext = file.name.split('.').pop().toLowerCase()
  if (!['pdf', 'docx', 'txt'].includes(ext)) {
    await alertWarning({
      title: 'Formato Não Suportado',
      message: 'Envie um modelo de planejamento em formato .PDF ou .DOCX.'
    })
    return
  }

  isParsingModel.value = true
  try {
    const parsed = await iaApi.parsePlanningModel(file)
    parsedModelReport.value = parsed

    if (parsed.planType && planningTypes.some(t => t.id === parsed.planType)) {
      selectedType.value = parsed.planType
    }
    if (parsed.title) activePlanForm.value.title = parsed.title
    if (parsed.subject) activePlanForm.value.subject = parsed.subject
    if (parsed.period) activePlanForm.value.period = parsed.period
    if (parsed.bncc) activePlanForm.value.bncc = parsed.bncc

    if (parsed.customFields && typeof parsed.customFields === 'object') {
      customFields.value = {
        ...createEmptyCustomFields(),
        ...parsed.customFields
      }
    }

    if (Array.isArray(parsed.moments) && parsed.moments.length > 0) {
      editorMoments.value = parsed.moments.map((m, idx) => ({
        id: m.id || `mom-${idx + 1}`,
        title: m.title || `Momento ${idx + 1}`,
        duration: m.duration || '20 min',
        type: m.type || 'Atividade Pratica',
        description: m.description || '',
        activities: Array.isArray(m.activities) ? m.activities : [],
        exercises: Array.isArray(m.exercises) ? m.exercises : [],
        agendaRequests: Array.isArray(m.agendaRequests) ? m.agendaRequests : []
      }))
    }

    if (parsed.bnccFormattedAnalysis) {
      bnccDecodedResult.value = {
        formattedAnalysis: parsed.bnccFormattedAnalysis
      }
    }

    editorOpened.value = true
    wantsAdaptation.value = true
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Ler Modelo',
      message: err.message || 'Não foi possível analisar o documento de modelo com a IA.'
    })
  } finally {
    isParsingModel.value = false
  }
}

async function decodeBnccWithJess() {
  if (!activePlanForm.value.bncc.trim()) return
  isDecodingBncc.value = true
  try {
    const res = await iaApi.decodeBncc(
      activePlanForm.value.bncc,
      activePlanForm.value.subject,
      activePlanForm.value.classTarget
    )
    bnccDecodedResult.value = res
  } catch (err) {
    await alertDanger({
      title: 'Erro na Decodificação BNCC',
      message: err.message || 'Não foi possível decodificar o código BNCC com a JESS.'
    })
  } finally {
    isDecodingBncc.value = false
  }
}

function applyDecodedBnccToForm() {
  if (!bnccDecodedResult.value) return
  const sf = bnccDecodedResult.value.suggestedPlanFields || {}
  if (!activePlanForm.value.title && sf.title) {
    activePlanForm.value.title = sf.title
  }
  if (sf.objetivoAprendizagem) customFields.value.objetivoAprendizagem = sf.objetivoAprendizagem
  if (sf.passoIntroducao) customFields.value.passoIntroducao = sf.passoIntroducao
  if (sf.passoDesenvolvimento) customFields.value.passoDesenvolvimento = sf.passoDesenvolvimento
  if (sf.passoConclusao) customFields.value.passoConclusao = sf.passoConclusao
  if (sf.recursosDidaticos) customFields.value.recursosDidaticos = sf.recursosDidaticos
  if (sf.avaliacaoRapidaAula) customFields.value.avaliacaoRapidaAula = sf.avaliacaoRapidaAula

  if (selectedType.value === 'anual' && bnccDecodedResult.value.formattedAnalysis) {
    customFields.value.competenciasBncc = bnccDecodedResult.value.formattedAnalysis
  }

  const skill = bnccDecodedResult.value.decodedSkills?.[0]
  if (skill && editorMoments.value.length === 0) {
    editorMoments.value = [
      {
        id: 'mom-bncc-1',
        title: '1. Introdução & Ativação (BNCC ' + skill.code + ')',
        duration: '15 min',
        type: 'Introducao',
        description: skill.steps?.introduction || skill.centralAction || '',
        activities: [{ name: skill.centralAction || 'Atividade inicial BNCC', completed: false }],
        exercises: [],
        agendaRequests: []
      },
      {
        id: 'mom-bncc-2',
        title: '2. Desenvolvimento & Ação Central',
        duration: '25 min',
        type: 'Atividade Pratica',
        description: skill.steps?.development || skill.methodology || '',
        activities: [{ name: `Recursos: ${skill.resources || 'Materiais multimodais'}`, completed: false }],
        exercises: [],
        agendaRequests: []
      },
      {
        id: 'mom-bncc-3',
        title: '3. Fechamento & Critério de Êxito',
        duration: '10 min',
        type: 'Fechamento',
        description: skill.steps?.closing || skill.successCriteria || '',
        activities: [],
        exercises: [{ name: skill.successCriteria || 'Avaliação formativa', type: 'Regular' }],
        agendaRequests: []
      }
    ]
  }
}

async function runStudentAdaptationWithAi() {
  const query = adaptationStudentQuery.value.trim() || activePlanForm.value.classTarget
  if (!query) {
    await alertWarning({
      title: 'Informe o Estudante',
      message: 'Digite ou selecione o nome do estudante cadastrado para promover as adaptações.'
    })
    return
  }

  const targetStudent = findStudent(query)
  if (!targetStudent || !hasSufficientPeiCharacteristics(targetStudent)) {
    await alertDanger({
      title: 'Informações Insuficientes',
      message: 'esse aluno não possuí informações suficientes para que possamos realizar o pei'
    })
    return
  }

  isAdaptingWithAi.value = true
  try {
    const pt = currentPlanTypeData.value
    const res = await iaApi.adaptPlanning(
      {
        type: pt?.dbType || selectedType.value,
        selectedType: selectedType.value,
        title: activePlanForm.value.title,
        subject: activePlanForm.value.subject,
        period: activePlanForm.value.period,
        classTarget: activePlanForm.value.classTarget,
        bncc: activePlanForm.value.bncc,
        customFields: getRelevantCustomFieldsForType(selectedType.value),
        moments: editorMoments.value
      },
      query,
      matchedStudentPreview.value?.id || null
    )

    adaptationResult.value = res

    if (res.adaptedMoments && Array.isArray(res.adaptedMoments) && res.adaptedMoments.length > 0) {
      editorMoments.value = res.adaptedMoments
    }

    if (res.updatedCustomFields && typeof res.updatedCustomFields === 'object') {
      for (const [k, v] of Object.entries(res.updatedCustomFields)) {
        if (v && String(v).trim() && k in customFields.value) {
          customFields.value[k] = v
        }
      }
    }

    if (selectedType.value === 'pei' && !activePlanForm.value.title && res.student?.name) {
      activePlanForm.value.title = `PEI Colaborativo & Plano de Ação - ${res.student.name} (${res.student.inclusiveProfile})`
    }
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Adaptar Planejamento',
      message: err.message || 'Não foi possível gerar as adaptações com a JESS.'
    })
  } finally {
    isAdaptingWithAi.value = false
  }
}

async function copyCompleteDocument() {
  const txt = adaptationResult.value?.completeDocumentMarkdown || adaptationResult.value?.bnccDecodingAndProcedures || ''
  if (!txt) return
  try {
    await navigator.clipboard.writeText(txt)
    await alertSuccess({
      title: 'Documento Copiado',
      message: 'O documento completo com planejamento, procedimentos e adaptações foi copiado para a área de transferência!'
    })
  } catch {}
}

function fillExampleForCurrentType() {
  const teacher = currentUser.value?.name || 'Profa. Kero Albuquerque'
  if (selectedType.value === 'anual') {
    activePlanForm.value.title = 'Mapa Anual de Ciências da Natureza - 5º Ano (Visão Macro)'
    activePlanForm.value.subject = 'Ciências da Natureza'
    activePlanForm.value.period = 'Ano Letivo 2026 (200 dias letivos)'
    activePlanForm.value.bncc = 'EF05CI01, EF05CI02, EF05CI08'
    customFields.value.identificacao = `Escola Municipal Paulo Freire | ${teacher} | Ciências da Natureza | ${activePlanForm.value.classTarget || '5º Ano A'} | Alinhado ao PPP`
    customFields.value.objetivosGerais = 'Desenvolver o pensamento científico e investigativo sobre o ciclo hidrológico, cadeias alimentares, nutrição humana e sustentabilidade ao longo do ano.'
    customFields.value.competenciasBncc = 'EF05CI01 (Propriedades físicas dos materiais), EF05CI02 (Ciclo hidrológico e ecossistemas), EF05CI08 (Nutrição e integração dos sistemas do corpo).'
    customFields.value.conteudosEixos = 'Eixo 1 (Fev-Abr): Matéria, Água e Ecossistemas | Eixo 2 (Mai-Jul): Corpo Humano e Saúde | Eixo 3 (Ago-Nov): Terra, Universo e Sustentabilidade (com 2 semanas de margem de flexibilidade).'
    customFields.value.metodologiaGeral = 'Ensino por investigação estruturado no DUA, com uso de laboratórios práticos, organizadores visuais PECS e projetos interdisciplinares.'
    customFields.value.sistemaAvaliacao = 'Avaliação diagnóstica no início de cada bimestre, formativa contínua por rubricas/portfólios e somativa com provas adaptadas.'
    customFields.value.referenciasBibliograficas = 'BRASIL. Base Nacional Comum Curricular (BNCC); Projeto Político Pedagógico (PPP) da Escola, 2026.'
  } else if (selectedType.value === 'bimestral_trimestral') {
    activePlanForm.value.title = 'Ciclo Tático 1º Bimestre: Água, Biomas e Cadeias Alimentares'
    activePlanForm.value.subject = 'Ciências da Natureza'
    activePlanForm.value.period = '1º Bimestre (Fev - Abr)'
    activePlanForm.value.bncc = 'EF05CI02, EF05CI03'
    customFields.value.objetivosEspecificos = 'Compreender a importância da cobertura vegetal para o ciclo da água e representar cadeias alimentares nos biomas brasileiros.'
    customFields.value.detalhamentoConteudos = '1. Ciclo hidrológico e estados físicos; 2. Cobertura vegetal e erosão; 3. Biomas brasileiros; 4. Produtores, consumidores e decompositores.'
    customFields.value.cronogramaSemanas = 'Semanas 1-2: Ciclo da Água | Semanas 3-5: Biomas e Vegetação | Semanas 6-7: Cadeias e Teias Alimentares | Semana 8: Revisão e Avaliação Bimestral.'
    customFields.value.estrategiasMetodologicas = 'Construção de terrário experimental em grupos, leitura de mapas táteis de alto contraste e jogo cooperativo de cadeia alimentar.'
    customFields.value.instrumentosAvaliacao = 'Relatório ilustrado do terrário (15/03), Seminário em duplas (29/03) e Prova Bimestral Regular/Adaptada (12/04).'
    customFields.value.criteriosPesosAvaliacao = 'Experimento e Relatório (Peso 3,0) + Seminário Temático (Peso 3,0) + Avaliação Bimestral (Peso 4,0).'
  } else if (selectedType.value === 'mensal_semanal') {
    activePlanForm.value.title = 'Rotina Semanal: Produtores, Consumidores e Decompositores'
    activePlanForm.value.subject = 'Ciências da Natureza'
    activePlanForm.value.period = '1º Bimestre - Semana 4'
    activePlanForm.value.bncc = 'EF05CI02'
    customFields.value.divisaoSemanalConteudos = 'Segunda (2 aulas): Retomada visual de biomas e introdução à cadeia alimentar | Quarta (2 aulas): Oficina de montagem de teia alimentar no laboratório | Sexta (1 aula): Correção comentada e autoavaliação.'
    customFields.value.revisaoAjusteRitmo = 'Como parte da turma apresentou dúvida sobre o papel dos fungos e bactérias na semana anterior, os primeiros 20 min de segunda-feira serão dedicados a uma revisão com imagens ampliadas.'
    customFields.value.materiaisLivrosPaginas = 'Livro Didático de Ciências págs. 34 a 41, Apostila Complementar págs. 10-12 e fichas adaptadas em fonte 22pt.'
    customFields.value.tarefasExtraclasse = 'Pesquisar com a família um animal nativo do Cerrado e registrar (por texto, colagem ou desenho) o que ele consome.'
    customFields.value.previsaoRecursosFisicos = 'Reservar o Laboratório de Ciências para quarta-feira, projetor multimídia, lupas de mão e solicitar 26 cópias coloridas na secretaria.'
  } else if (selectedType.value === 'diario') {
    activePlanForm.value.title = 'Plano de Aula: Identificando as Características do Relevo Brasileiro'
    activePlanForm.value.subject = 'História & Geografia'
    activePlanForm.value.period = 'Aula de 50 minutos'
    activePlanForm.value.bncc = 'EF05GE02'
    customFields.value.objetivoAprendizagem = 'Ao final destes 50 minutos, o aluno deve ser capaz de identificar e diferenciar planaltos, planícies e depressões no relevo brasileiro.'
    customFields.value.cronogramaInternoTempo = '10 min: Engajamento Inicial | 30 min: Desenvolvimento (15 min explicação + 15 min maquete/mapa tátil) | 10 min: Fechamento e Checagem Rápida'
    customFields.value.passoIntroducao = 'Exibição de fotografias de paisagens locais da cidade e pergunta disparadora: "Por que algumas ruas são tão íngremes e outras planas?".'
    customFields.value.passoDesenvolvimento = 'Apresentação multimodal com slides de alto contraste e exploração em grupos de modelos táteis em argila/EVA representando planalto, planície e depressão.'
    customFields.value.passoConclusao = 'Sistematização no quadro com colagem colaborativa dos cartões de cada forma de relevo.'
    customFields.value.recursosDidaticos = 'Mapa físico do Brasil em relevo tátil, slides visuais, cartões PECS, vídeo curto legendado (3 min) e folha impressa de atividades.'
    customFields.value.avaliacaoRapidaAula = 'Pergunta rápida de saída (Exit Ticket): cada estudante associa 1 imagem de paisagem à placa correspondente (Planalto ou Planície).'
  } else if (selectedType.value === 'pei') {
    handleTargetChange()
    activePlanForm.value.title = 'PEI Colaborativo: Flexibilização Curricular - Lucas Gabriel (TEA)'
    activePlanForm.value.subject = 'Ciências da Natureza'
    activePlanForm.value.period = 'Vigência 2026 - Revisão Bimestral'
    activePlanForm.value.bncc = 'EF05CI02'
    if (!customFields.value.equipeColaborativa) {
      customFields.value.equipeColaborativa = `${teacher} (Regente), Prof. Marcos Vinícius (AEE), Coordenação Pedagógica, Mariana Oliveira (Mãe) e Fonoaudióloga.`
    }
    if (!customFields.value.dadosHistoricoAluno) {
      customFields.value.dadosHistoricoAluno = 'Lucas Gabriel Oliveira, 10 anos, matriculado no 5º Ano A. Laudo de TEA Nível 1 de Suporte (CID F84.0). Forte engajamento familiar e interesse especial por animais.'
    }
    customFields.value.avaliacaoLinhaBase = 'Habilidades: ótima memória visual, leitura fluente de frases curtas e domínio de classificação por cores. Barreiras: hipersensibilidade auditiva e dificuldade em transições não antecipadas.'
    customFields.value.objetivosIndividuaisPorte = 'Curto prazo: Concluir tarefas de 25 min com Time Timer. Médio prazo: Realizar atividades em dupla com colega mediador. Adaptações de Pequeno Porte: tempo estendido (+50%), enunciados curtos e fonte ampliada.'
    customFields.value.metodologiasAdaptadas = 'Antecipação de rotina com pictogramas PECS na carteira, uso de material concreto manipulável e comandos divididos em até duas etapas.'
    customFields.value.tecnologiaAssistiva = 'Abafador de ruídos auricular, Cronômetro visual Time Timer e Pranchas de Comunicação Aumentativa.'
    customFields.value.criteriosAvaliacaoPei = 'Avaliado pelo seu próprio progresso em relação às metas individuais traçadas neste PEI (autonomia no checklist e expressão por pranchas/oralidade), não pela média da turma.'
    customFields.value.cronogramaRevisaoPei = 'Reuniões bimestrais da equipe multidisciplinar (Regente, AEE, Coordenação e Família): 20/04/2026, 25/06/2026, 20/09/2026 e 30/11/2026.'
  }
}

function getHighlightFieldsForPlan(plan) {
  const cf = plan.customFields || {}
  const list = []
  const labelMap = {
    objetivosGerais: 'Objetivos Anuais',
    conteudosEixos: 'Eixos Temáticos',
    sistemaAvaliacao: 'Avaliação Anual',
    objetivosEspecificos: 'Objetivos do Ciclo',
    cronogramaSemanas: 'Cronograma Semanal',
    instrumentosAvaliacao: 'Instrumentos e Datas',
    criteriosPesosAvaliacao: 'Critérios e Pesos',
    divisaoSemanalConteudos: 'Divisão Semanal',
    materiaisLivrosPaginas: 'Livros e Páginas',
    previsaoRecursosFisicos: 'Recursos Físicos',
    objetivoAprendizagem: 'Objetivo da Aula',
    cronogramaInternoTempo: 'Cronograma Interno',
    avaliacaoRapidaAula: 'Avaliação da Aula',
    equipeColaborativa: 'Equipe PEI',
    avaliacaoLinhaBase: 'Linha de Base',
    objetivosIndividuaisPorte: 'Objetivos Individuais',
    cronogramaRevisaoPei: 'Revisão do PEI'
  }
  for (const [k, label] of Object.entries(labelMap)) {
    if (cf[k]) {
      list.push({ label, value: cf[k] })
    }
  }
  return list
}

const gedFiles = ref([])

const filteredGedFiles = computed(() => {
  if (selectedGedCategory.value === 'Todos') return gedFiles.value
  return gedFiles.value.filter(f => f.category === selectedGedCategory.value)
})

async function loadPlans() {
  try {
    const list = await planejamentosApi.list()
    plansList.value = Array.isArray(list) ? list : []
  } catch (err) {
    console.error('Erro ao carregar planos:', err)
  }
}

async function loadGedFiles() {
  try {
    const list = await gedApi.list()
    if (Array.isArray(list) && list.length > 0) {
      gedFiles.value = list.map(item => ({
        id: item.id,
        title: item.title,
        extension: item.fileName?.split('.').pop() || 'pdf',
        category: item.category,
        size: item.fileSize,
        description: item.guidelines,
        date: item.createdAt,
        urlArquivo: item.urlArquivo
      }))
    }
  } catch (err) {
    console.error('Erro ao carregar arquivos GED:', err)
  }
}

function getRelevantCustomFieldsForType(typeId) {
  const cf = customFields.value
  const base = (() => {
    if (typeId === 'anual') {
      return {
        identificacao: cf.identificacao,
        objetivosGerais: cf.objetivosGerais,
        competenciasBncc: cf.competenciasBncc,
        conteudosEixos: cf.conteudosEixos,
        metodologiaGeral: cf.metodologiaGeral,
        sistemaAvaliacao: cf.sistemaAvaliacao,
        referenciasBibliograficas: cf.referenciasBibliograficas
      }
    }
    if (typeId === 'bimestral_trimestral') {
      return {
        objetivosEspecificos: cf.objetivosEspecificos,
        detalhamentoConteudos: cf.detalhamentoConteudos,
        cronogramaSemanas: cf.cronogramaSemanas,
        estrategiasMetodologicas: cf.estrategiasMetodologicas,
        instrumentosAvaliacao: cf.instrumentosAvaliacao,
        criteriosPesosAvaliacao: cf.criteriosPesosAvaliacao
      }
    }
    if (typeId === 'mensal_semanal') {
      return {
        divisaoSemanalConteudos: cf.divisaoSemanalConteudos,
        revisaoAjusteRitmo: cf.revisaoAjusteRitmo,
        materiaisLivrosPaginas: cf.materiaisLivrosPaginas,
        tarefasExtraclasse: cf.tarefasExtraclasse,
        previsaoRecursosFisicos: cf.previsaoRecursosFisicos
      }
    }
    if (typeId === 'diario') {
      return {
        temaAula: activePlanForm.value.title,
        objetivoAprendizagem: cf.objetivoAprendizagem,
        cronogramaInternoTempo: cf.cronogramaInternoTempo,
        passoIntroducao: cf.passoIntroducao,
        passoDesenvolvimento: cf.passoDesenvolvimento,
        passoConclusao: cf.passoConclusao,
        recursosDidaticos: cf.recursosDidaticos,
        avaliacaoRapidaAula: cf.avaliacaoRapidaAula
      }
    }
    if (typeId === 'pei') {
      return {
        equipeColaborativa: cf.equipeColaborativa,
        dadosHistoricoAluno: cf.dadosHistoricoAluno,
        avaliacaoLinhaBase: cf.avaliacaoLinhaBase,
        objetivosIndividuaisPorte: cf.objetivosIndividuaisPorte,
        metodologiasAdaptadas: cf.metodologiasAdaptadas,
        tecnologiaAssistiva: cf.tecnologiaAssistiva,
        criteriosAvaliacaoPei: cf.criteriosAvaliacaoPei,
        cronogramaRevisaoPei: cf.cronogramaRevisaoPei
      }
    }
    return {}
  })()

  if (adaptationResult.value?.completeDocumentMarkdown) {
    base.documentoAdaptadoCompleto = adaptationResult.value.completeDocumentMarkdown
  }
  return base
}

async function savePlan() {
  if (!activePlanForm.value.title.trim()) {
    await alertWarning({
      title: 'Título Obrigatório',
      message: 'Informe o título ou tema do planejamento antes de salvar.'
    })
    return
  }

  if (selectedType.value === 'pei') {
    const targetStudent = findStudent(activePlanForm.value.classTarget || adaptationStudentQuery.value)
    if (!targetStudent || !hasSufficientPeiCharacteristics(targetStudent)) {
      await alertDanger({
        title: 'Informações Insuficientes',
        message: 'esse aluno não possuí informações suficientes para que possamos realizar o pei'
      })
      return
    }
  }

  // Se o planejamento vier de modelo, abrir modal para listar as turmas e vincular
  const isFromModel = planningFlow.value === 'modelo' || Boolean(parsedModelReport.value)
  if (isFromModel) {
    if (registeredClasses.value.length > 0) {
      const found = registeredClasses.value.find(c =>
        `${c.name} - ${c.shift}` === activePlanForm.value.classTarget ||
        c.name === activePlanForm.value.classTarget
      )
      modelBindingChoice.value = found ? found.id : registeredClasses.value[0].id
    } else {
      modelBindingChoice.value = 'postponed'
    }
    isModelClassModalOpen.value = true
    return
  }

  await executeSavePlan(null, activePlanForm.value.classTarget)
}

async function confirmModelClassBindingAndSave() {
  isModelClassModalOpen.value = false
  let targetClassId = null
  let targetClassName = 'Vincular turma posteriormente no estúdio'

  if (modelBindingChoice.value !== 'postponed') {
    const cls = registeredClasses.value.find(c =>
      c.id === modelBindingChoice.value || String(c.id) === String(modelBindingChoice.value)
    )
    if (cls) {
      targetClassId = cls.id
      targetClassName = `${cls.name} - ${cls.shift}`
    }
  }

  await executeSavePlan(targetClassId, targetClassName)
}

async function executeSavePlan(customClassId = null, customClassTarget = null) {
  try {
    const pt = currentPlanTypeData.value
    const typeLabel = pt ? pt.dbType : 'Mensal / Semanal'

    let foundClassId = customClassId
    const target = customClassTarget || activePlanForm.value.classTarget || 'Vincular turma posteriormente no estúdio'

    if (foundClassId === null && target && target !== 'Vincular turma posteriormente no estúdio') {
      const matchedClass = registeredClasses.value.find(c =>
        `${c.name} - ${c.shift}` === target ||
        c.name === target ||
        (c.name && target.includes(c.name))
      )
      if (matchedClass) {
        foundClassId = matchedClass.id
      } else {
        const matchedStudent = findStudent(target)
        if (matchedStudent && (matchedStudent.classId || matchedStudent.turmaId)) {
          foundClassId = matchedStudent.classId || matchedStudent.turmaId
        }
      }
    }

    const payloadCustomFields = getRelevantCustomFieldsForType(selectedType.value)

    const created = await planejamentosApi.create({
      title: activePlanForm.value.title,
      subject: activePlanForm.value.subject,
      period: activePlanForm.value.period || pt?.periodPlaceholder || '2026',
      classId: foundClassId,
      classTarget: target,
      bncc: activePlanForm.value.bncc || 'Geral',
      type: typeLabel,
      customFields: payloadCustomFields,
      moments: editorMoments.value.length > 0 ? editorMoments.value : undefined
    })

    plansList.value.unshift(created)
    resetFormToZero(selectedType.value)

    const bindingInfo = target === 'Vincular turma posteriormente no estúdio'
      ? 'Salvo com opção: Vincular turma posteriormente no estúdio'
      : `Turma vinculada: ${target}`

    await alertSuccess({
      title: 'Planejamento Salvo com Sucesso',
      message: `O ${pt?.title || 'planejamento'} foi salvo com todas as atividades no banco de dados! (${bindingInfo})`
    })
  } catch (err) {
    await alertDanger({
      title: 'Erro ao Salvar Planejamento',
      message: err.message || 'Erro de conexão ao salvar planejamento.'
    })
  }
}

function handleGedDrop(e) {
  isGedDragging.value = false
  const file = e.dataTransfer?.files?.[0]
  addGedFile(file)
}

function handleGedSelect(e) {
  const file = e.target?.files?.[0]
  addGedFile(file)
}

async function addGedFile(file) {
  if (!file) return
  const ext = file.name.split('.').pop().toLowerCase()
  if (!['docx', 'pdf', 'txt'].includes(ext)) {
    await alertWarning({
      title: 'Formato Não Suportado',
      message: 'Aceitos somente arquivos nos formatos .docx, .pdf e .txt.'
    })
    return
  }

  try {
    await gedApi.upload({
      title: file.name,
      category: 'Modelos PEI',
      guidelines: 'Arquivo adicionado ao repositório institucional.'
    }, file)
    await loadGedFiles()
    await alertSuccess({
      title: 'Arquivo Enviado',
      message: 'Arquivo adicionado com sucesso ao repositório GED!'
    })
  } catch (err) {
    await alertDanger({
      title: 'Erro no Envio',
      message: err.message || 'Erro de conexão ao enviar arquivo para o GED.'
    })
  }
}

async function downloadSimulated(file) {
  try {
    await gedApi.download(file.id)
    if (file.urlArquivo) {
      window.open('http://localhost:3000' + file.urlArquivo, '_blank')
    } else {
      await alertInfo({
        title: 'Download Registrado',
        message: `Download registrado: ${file.title}`
      })
    }
  } catch (err) {
    await alertInfo({
      title: 'Download do Arquivo',
      message: `Download iniciado para: ${file.title}`
    })
  }
}

async function loadClasses() {
  try {
    const list = await turmasApi.list()
    registeredClasses.value = Array.isArray(list) ? list : []
    if (registeredClasses.value.length > 0 && !activePlanForm.value.classTarget) {
      activePlanForm.value.classTarget = `${registeredClasses.value[0].name} - ${registeredClasses.value[0].shift}`
    }
  } catch (err) {
    console.error('Erro ao carregar turmas em planejamento:', err)
  }
}

onMounted(async () => {
  await Promise.all([
    loadPlans(),
    loadGedFiles(),
    loadClasses(),
    fetchStudents()
  ])
  resetFormToZero('anual')
})
</script>
