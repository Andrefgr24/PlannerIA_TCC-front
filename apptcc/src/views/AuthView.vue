<template>
  <div class="min-h-screen w-full flex flex-col lg:flex-row bg-[#FAF7F2] font-sans antialiased text-stone-800 selection:bg-brand-500 selection:text-white">
    <!-- LADO ESQUERDO: Apresentação da Bússola e Hero Branding -->
    <div class="lg:w-1/2 relative bg-gradient-to-br from-[#FFF9F2] via-[#FAF5ED] to-[#F3ECE2] border-b lg:border-b-0 lg:border-r border-brand-200/60 p-8 sm:p-12 lg:p-16 flex flex-col justify-between overflow-hidden">
      <!-- Elementos decorativos de fundo (círculos e traços de bússola estilizados) -->
      <div class="absolute -right-24 -top-24 w-96 h-96 rounded-full bg-brand-500/5 blur-3xl pointer-events-none"></div>
      <div class="absolute -left-20 bottom-10 w-80 h-80 rounded-full bg-amber-500/5 blur-2xl pointer-events-none"></div>
      
      <!-- Círculos concêntricos sutis inspirados em Rosa dos Ventos -->
      <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[520px] h-[520px] rounded-full border border-brand-500/[0.07] pointer-events-none hidden sm:block"></div>
      <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[380px] h-[380px] rounded-full border border-brand-500/[0.08] border-dashed pointer-events-none hidden sm:block"></div>

      <!-- Topo: Badge de Sistema Pedagógico -->
      <div class="relative z-10 flex items-center justify-between">
        <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white/80 border border-brand-200/80 shadow-sm backdrop-blur-sm">
          <span class="w-2 h-2 rounded-full bg-brand-500 animate-pulse"></span>
          <span class="text-xs font-black tracking-wider uppercase text-brand-800">
            Plataforma Pedagógica &bull; 2026
          </span>
        </div>

        <div class="hidden sm:flex items-center gap-1.5 text-xs font-semibold text-stone-500">
          <Sparkles class="w-4 h-4 text-brand-500" />
          <span>Inteligência Artificial & PEI</span>
        </div>
      </div>

      <!-- Centro: Logo da Bússola e Proposta de Valor -->
      <div class="relative z-10 my-auto py-8 sm:py-12 flex flex-col items-center text-center max-w-lg mx-auto">
        <!-- Logo Oficial Bússola -->
        <div class="relative group mb-6 transition-transform duration-300 hover:scale-[1.02]">
          <div class="absolute inset-0 bg-brand-500/10 rounded-3xl blur-xl group-hover:bg-brand-500/20 transition-all"></div>
          <div class="relative p-6 sm:p-8 bg-white/85 rounded-3xl border border-brand-200/70 shadow-soft backdrop-blur-sm">
            <img
              src="../assets/logo-bussola-full.png"
              alt="Bússola - Guiando sua jornada de planejamento!"
              class="w-64 sm:w-80 h-auto object-contain mx-auto drop-shadow-sm"
              loading="eager"
            />
          </div>
        </div>

        <!-- Descrição Acolhedora para Professores -->
        <h1 class="text-2xl sm:text-3xl font-black text-stone-900 tracking-tight leading-tight">
          O assistente inteligente do seu planejamento escolar
        </h1>
        
        <p class="mt-3 text-sm sm:text-base text-stone-600 font-medium leading-relaxed">
          Alinhado às diretrizes da <strong class="text-brand-700">BNCC</strong>, aos princípios do <strong class="text-brand-700">DUA</strong> e com suporte completo à elaboração do <strong class="text-brand-700">PEI</strong> adaptativo com a IA JESS.
        </p>

        <!-- Destaques em Cartões -->
        <div class="grid grid-cols-2 gap-3 mt-8 w-full text-left">
          <div class="p-3.5 rounded-2xl bg-white/70 border border-brand-200/60 backdrop-blur-sm flex items-start gap-3">
            <div class="p-2 rounded-xl bg-brand-100 text-brand-700 flex-shrink-0">
              <Compass class="w-4 h-4" />
            </div>
            <div>
              <p class="text-xs font-bold text-stone-900">5 Modos de Aula</p>
              <p class="text-[11px] text-stone-500">Do plano rápido a sequências completas</p>
            </div>
          </div>

          <div class="p-3.5 rounded-2xl bg-white/70 border border-brand-200/60 backdrop-blur-sm flex items-start gap-3">
            <div class="p-2 rounded-xl bg-amber-100 text-amber-800 flex-shrink-0">
              <ShieldCheck class="w-4 h-4" />
            </div>
            <div>
              <p class="text-xs font-bold text-stone-900">Inclusão Total</p>
              <p class="text-[11px] text-stone-500">Adaptações individuais e DUA</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Rodapé Lado Esquerdo -->
      <div class="relative z-10 text-center lg:text-left flex flex-col sm:flex-row items-center justify-between gap-2 pt-6 border-t border-brand-200/60 text-xs text-stone-500">
        <span>© 2026 Bússola &bull; Todos os direitos reservados</span>
        <span class="inline-flex items-center gap-1 text-brand-700 font-semibold">
          <BookOpen class="w-3.5 h-3.5" />
          Desenvolvido para educadores
        </span>
      </div>
    </div>

    <!-- LADO DIREITO: Interface Clean (Login & Cadastro) -->
    <div class="lg:w-1/2 bg-white flex flex-col justify-center p-6 sm:p-12 lg:p-16 relative">
      <div class="w-full max-w-md mx-auto">
        <!-- Switch de Cabeçalho / Abas Elegantes -->
        <div class="flex items-center justify-center p-1 bg-stone-100/90 rounded-2xl border border-stone-200/80 mb-8 max-w-xs mx-auto">
          <button
            type="button"
            @click="switchMode('login')"
            :class="[
              'flex-1 py-2 text-xs font-bold rounded-xl transition-all duration-200 flex items-center justify-center gap-1.5',
              mode === 'login'
                ? 'bg-white text-brand-700 shadow-sm'
                : 'text-stone-500 hover:text-stone-900'
            ]"
          >
            <span>Entrar</span>
          </button>
          <button
            type="button"
            @click="switchMode('register')"
            :class="[
              'flex-1 py-2 text-xs font-bold rounded-xl transition-all duration-200 flex items-center justify-center gap-1.5',
              mode === 'register'
                ? 'bg-white text-brand-700 shadow-sm'
                : 'text-stone-500 hover:text-stone-900'
            ]"
          >
            <span>Cadastre-se</span>
          </button>
        </div>

        <!-- MODO LOGIN -->
        <div v-if="mode === 'login'" class="space-y-6">
          <div class="text-left">
            <h2 class="text-2xl sm:text-3xl font-black text-stone-900 tracking-tight">
              Acesso do Professor
            </h2>
            <p class="text-xs sm:text-sm text-stone-500 mt-1.5">
              Digite seu e-mail e senha para acessar sua área de planejamento.
            </p>
          </div>

          <!-- Mensagem de Alerta/Feedback -->
          <!-- Alerta de Sessão Expirada por Inatividade (2h) -->
          <div
            v-if="sessionExpiredNotice"
            class="p-4 rounded-2xl bg-amber-50 border border-amber-200/90 flex items-start gap-3 text-xs text-amber-900 shadow-sm"
          >
            <div class="p-1.5 rounded-lg bg-amber-100 text-amber-800 flex-shrink-0 mt-0.5">
              <Clock class="w-4 h-4" />
            </div>
            <div class="space-y-0.5 flex-1">
              <p class="font-bold text-amber-950 text-xs sm:text-sm">Sessão Expirada por Inatividade</p>
              <p class="text-amber-800 text-[11.5px] leading-relaxed">
                Por medida de segurança e proteção aos dados pedagógicos e dos estudantes, sua sessão foi finalizada após 2 horas sem interações. O token de login foi inativado. Por favor, acesse novamente.
              </p>
            </div>
            <button
              type="button"
              @click="sessionExpiredNotice = false"
              class="text-amber-500 hover:text-amber-800 text-sm font-bold p-1 leading-none cursor-pointer"
              title="Fechar aviso"
            >
              ✕
            </button>
          </div>

          <div
            v-if="errorMessage"
            class="p-3.5 rounded-xl bg-rose-50 border border-rose-200 flex items-start gap-2.5 text-xs text-rose-800 animate-shake"
          >
            <AlertCircle class="w-4 h-4 text-rose-600 flex-shrink-0 mt-0.5" />
            <span class="flex-1 font-medium">{{ errorMessage }}</span>
          </div>

          <div
            v-if="successMessage"
            class="p-3.5 rounded-xl bg-emerald-50 border border-emerald-200 flex items-start gap-2.5 text-xs text-emerald-800"
          >
            <CheckCircle2 class="w-4 h-4 text-emerald-600 flex-shrink-0 mt-0.5" />
            <span class="flex-1 font-medium">{{ successMessage }}</span>
          </div>

          <form @submit.prevent="handleLogin" class="space-y-4">
            <!-- Campo LOGIN (E-mail) -->
            <div class="space-y-1.5">
              <label for="login-email" class="block text-xs font-bold text-stone-700 uppercase tracking-wider">
                LOGIN (E-MAIL)
              </label>
              <div class="relative">
                <Mail class="w-4 h-4 text-stone-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
                <input
                  id="login-email"
                  v-model="loginForm.email"
                  type="email"
                  required
                  placeholder="seu.email@escola.com.br"
                  class="w-full bg-[#FAF7F2] border border-stone-200 rounded-xl pl-10 pr-4 py-3 text-sm text-stone-900 placeholder:text-stone-400 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20 focus:bg-white transition-all font-medium"
                />
              </div>
            </div>

            <!-- Campo SENHA -->
            <div class="space-y-1.5">
              <div class="flex items-center justify-between">
                <label for="login-password" class="block text-xs font-bold text-stone-700 uppercase tracking-wider">
                  SENHA
                </label>
                <button
                  type="button"
                  @click="handleForgotPassword"
                  class="text-xs font-semibold text-brand-600 hover:text-brand-700 hover:underline transition-colors"
                >
                  Esqueceu a senha?
                </button>
              </div>
              <div class="relative">
                <Lock class="w-4 h-4 text-stone-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
                <input
                  id="login-password"
                  v-model="loginForm.password"
                  :type="showPassword ? 'text' : 'password'"
                  required
                  placeholder="Digite sua senha de 6 dígitos"
                  class="w-full bg-[#FAF7F2] border border-stone-200 rounded-xl pl-10 pr-11 py-3 text-sm text-stone-900 placeholder:text-stone-400 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20 focus:bg-white transition-all font-medium"
                />
                <button
                  type="button"
                  @click="showPassword = !showPassword"
                  class="absolute right-3.5 top-1/2 -translate-y-1/2 text-stone-400 hover:text-stone-600 p-1"
                  title="Alternar visibilidade da senha"
                >
                  <EyeOff v-if="showPassword" class="w-4 h-4" />
                  <Eye v-else class="w-4 h-4" />
                </button>
              </div>
            </div>

            <!-- Lembrar meu acesso -->
            <div class="flex items-center justify-between pt-1">
              <label class="flex items-center gap-2 text-xs font-medium text-stone-600 cursor-pointer select-none">
                <input
                  v-model="loginForm.remember"
                  type="checkbox"
                  class="w-4 h-4 rounded text-brand-500 focus:ring-brand-400 border-stone-300 accent-brand-500"
                />
                <span>Lembrar meu acesso neste dispositivo</span>
              </label>
            </div>

            <!-- Botão Entrar -->
            <button
              type="submit"
              :disabled="isLoading"
              class="w-full py-3.5 px-6 rounded-xl bg-gradient-to-r from-brand-500 to-brand-600 hover:from-brand-600 hover:to-brand-700 active:scale-[0.99] text-white font-bold text-sm shadow-md shadow-brand-500/25 transition-all flex items-center justify-center gap-2 group disabled:opacity-70 disabled:cursor-not-allowed cursor-pointer mt-4"
            >
              <span v-if="isLoading" class="w-4 h-4 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
              <span v-else>Entrar na Plataforma</span>
              <ArrowRight v-if="!isLoading" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
            </button>
          </form>

          <!-- BOTÃO EM BAIXO SOLICITADO: "Primeira vez acessando a plataforma? Clique aqui e realize o cadastro" -->
          <div class="pt-6 border-t border-stone-200/80 text-center">
            <button
              type="button"
              @click="switchMode('register')"
              class="inline-block text-xs sm:text-sm font-semibold text-stone-600 hover:text-brand-600 transition-colors group cursor-pointer"
            >
              <span>Primeira vez acessando a plataforma? </span>
              <span class="text-brand-600 group-hover:text-brand-700 font-bold underline underline-offset-4">
                Clique aqui e realize o cadastro
              </span>
            </button>
          </div>
        </div>

        <!-- MODO CADASTRO (SIMPLES & EFICIENTE) -->
        <div v-else class="space-y-6">
          <div class="text-left">
            <div class="inline-flex items-center gap-1.5 text-xs font-bold px-2.5 py-1 rounded-full bg-brand-100 text-brand-700 mb-2">
              <User class="w-3.5 h-3.5" />
              <span>Novo Cadastro Docente</span>
            </div>
            <h2 class="text-2xl sm:text-3xl font-black text-stone-900 tracking-tight">
              Cadastro de Professores
            </h2>
            <p class="text-xs sm:text-sm text-stone-500 mt-1">
              Preencha os dados abaixo para começar a utilizar a Bússola.
            </p>
          </div>

          <!-- Mensagem de Alerta/Feedback -->
          <div
            v-if="errorMessage"
            class="p-3.5 rounded-xl bg-rose-50 border border-rose-200 flex items-start gap-2.5 text-xs text-rose-800 animate-shake"
          >
            <AlertCircle class="w-4 h-4 text-rose-600 flex-shrink-0 mt-0.5" />
            <span class="flex-1 font-medium">{{ errorMessage }}</span>
          </div>

          <form @submit.prevent="handleRegister" class="space-y-4">
            <!-- 1. Nome -->
            <div class="space-y-1.5">
              <label for="reg-name" class="block text-xs font-bold text-stone-700 uppercase tracking-wider">
                Nome Completo
              </label>
              <div class="relative">
                <User class="w-4 h-4 text-stone-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
                <input
                  id="reg-name"
                  v-model="registerForm.name"
                  type="text"
                  required
                  placeholder="Ex: Profa. Maria Clara Santos"
                  class="w-full bg-[#FAF7F2] border border-stone-200 rounded-xl pl-10 pr-4 py-2.5 text-sm text-stone-900 placeholder:text-stone-400 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20 focus:bg-white transition-all font-medium"
                />
              </div>
            </div>

            <!-- 2. Área de atuação (podendo selecionar mais de um) -->
            <div class="space-y-2">
              <div class="flex items-center justify-between">
                <label class="block text-xs font-bold text-stone-700 uppercase tracking-wider">
                  Área de Atuação
                </label>
                <span class="text-[11px] font-semibold text-brand-600">
                  {{ registerForm.areas.length }} selecionada(s)
                </span>
              </div>
              <p class="text-[11px] text-stone-500 -mt-1">
                Selecione todas as modalidades em que você leciona:
              </p>

              <div class="grid grid-cols-2 gap-2 pt-1">
                <button
                  type="button"
                  v-for="area in availableAreas"
                  :key="area.id"
                  @click="toggleArea(area.id)"
                  :class="[
                    'p-2.5 rounded-xl border text-left text-xs font-bold transition-all flex items-center justify-between gap-2',
                    registerForm.areas.includes(area.id)
                      ? 'bg-brand-500 text-white border-brand-500 shadow-sm'
                      : 'bg-[#FAF7F2] text-stone-700 border-stone-200 hover:border-brand-300 hover:bg-brand-50/40'
                  ]"
                >
                  <div class="flex items-center gap-2 truncate">
                    <component :is="area.icon" class="w-4 h-4 flex-shrink-0" />
                    <span class="truncate">{{ area.label }}</span>
                  </div>
                  <Check
                    v-if="registerForm.areas.includes(area.id)"
                    class="w-4 h-4 flex-shrink-0 text-white"
                  />
                </button>
              </div>
            </div>

            <!-- 3. E-mail (que será usado para logar na plataforma) -->
            <div class="space-y-1.5">
              <label for="reg-email" class="block text-xs font-bold text-stone-700 uppercase tracking-wider">
                E-mail (Login de acesso)
              </label>
              <div class="relative">
                <Mail class="w-4 h-4 text-stone-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
                <input
                  id="reg-email"
                  v-model="registerForm.email"
                  type="email"
                  required
                  placeholder="professora@escola.com.br"
                  class="w-full bg-[#FAF7F2] border border-stone-200 rounded-xl pl-10 pr-4 py-2.5 text-sm text-stone-900 placeholder:text-stone-400 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20 focus:bg-white transition-all font-medium"
                />
              </div>
            </div>

            <!-- 4. Senha de 6 dígitos (contendo letras e números) -->
            <div class="space-y-1.5">
              <label for="reg-password" class="block text-xs font-bold text-stone-700 uppercase tracking-wider">
                Senha (6 dígitos: letras e números)
              </label>
              <div class="relative">
                <Lock class="w-4 h-4 text-stone-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
                <input
                  id="reg-password"
                  v-model="registerForm.password"
                  :type="showPassword ? 'text' : 'password'"
                  maxlength="6"
                  required
                  placeholder="Ex: prof26"
                  class="w-full bg-[#FAF7F2] border border-stone-200 rounded-xl pl-10 pr-11 py-2.5 text-sm text-stone-900 placeholder:text-stone-400 focus:outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20 focus:bg-white transition-all font-medium"
                />
                <button
                  type="button"
                  @click="showPassword = !showPassword"
                  class="absolute right-3.5 top-1/2 -translate-y-1/2 text-stone-400 hover:text-stone-600 p-1"
                  title="Alternar visibilidade da senha"
                >
                  <EyeOff v-if="showPassword" class="w-4 h-4" />
                  <Eye v-else class="w-4 h-4" />
                </button>
              </div>

              <!-- Validador visual dinâmico de senha -->
              <div class="p-2.5 rounded-xl bg-stone-50 border border-stone-200/80 space-y-1.5 mt-2">
                <p class="text-[11px] font-bold text-stone-600 flex items-center justify-between">
                  <span>Requisitos da senha:</span>
                  <span
                    :class="[
                      'text-[10px] font-extrabold uppercase px-1.5 py-0.5 rounded',
                      isPasswordValid
                        ? 'bg-emerald-100 text-emerald-800'
                        : 'bg-stone-200 text-stone-600'
                    ]"
                  >
                    {{ registerForm.password.length }}/6 caracteres
                  </span>
                </p>

                <div class="grid grid-cols-3 gap-1.5 text-[11px]">
                  <div
                    :class="[
                      'flex items-center gap-1.5 font-medium transition-colors',
                      ruleExactLength ? 'text-emerald-700 font-bold' : 'text-stone-500'
                    ]"
                  >
                    <CheckCircle2 v-if="ruleExactLength" class="w-3.5 h-3.5 text-emerald-600 flex-shrink-0" />
                    <Circle v-else class="w-3.5 h-3.5 text-stone-300 flex-shrink-0" />
                    <span>6 dígitos</span>
                  </div>

                  <div
                    :class="[
                      'flex items-center gap-1.5 font-medium transition-colors',
                      ruleHasLetters ? 'text-emerald-700 font-bold' : 'text-stone-500'
                    ]"
                  >
                    <CheckCircle2 v-if="ruleHasLetters" class="w-3.5 h-3.5 text-emerald-600 flex-shrink-0" />
                    <Circle v-else class="w-3.5 h-3.5 text-stone-300 flex-shrink-0" />
                    <span>Letras</span>
                  </div>

                  <div
                    :class="[
                      'flex items-center gap-1.5 font-medium transition-colors',
                      ruleHasNumbers ? 'text-emerald-700 font-bold' : 'text-stone-500'
                    ]"
                  >
                    <CheckCircle2 v-if="ruleHasNumbers" class="w-3.5 h-3.5 text-emerald-600 flex-shrink-0" />
                    <Circle v-else class="w-3.5 h-3.5 text-stone-300 flex-shrink-0" />
                    <span>Números</span>
                  </div>
                </div>
              </div>
            </div>

            <!-- Botão Concluir Cadastro -->
            <button
              type="submit"
              :disabled="isLoading || !isFormComplete"
              class="w-full py-3.5 px-6 rounded-xl bg-gradient-to-r from-brand-500 to-brand-600 hover:from-brand-600 hover:to-brand-700 active:scale-[0.99] text-white font-bold text-sm shadow-md shadow-brand-500/25 transition-all flex items-center justify-center gap-2 group disabled:opacity-60 disabled:cursor-not-allowed cursor-pointer mt-4"
            >
              <span v-if="isLoading" class="w-4 h-4 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
              <span v-else>Concluir Cadastro & Começar</span>
              <ArrowRight v-if="!isLoading" class="w-4 h-4 transition-transform group-hover:translate-x-1" />
            </button>
          </form>

          <!-- Link para voltar ao Login -->
          <div class="pt-6 border-t border-stone-200/80 text-center">
            <button
              type="button"
              @click="switchMode('login')"
              class="inline-block text-xs sm:text-sm font-semibold text-stone-600 hover:text-brand-600 transition-colors group cursor-pointer"
            >
              <span>Já possui uma conta? </span>
              <span class="text-brand-600 group-hover:text-brand-700 font-bold underline underline-offset-4">
                Clique aqui para fazer login
              </span>
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useAuth } from '../composables/useAuth'
import { useModalDialog } from '../composables/useModalDialog'
import {
  Mail,
  Lock,
  User,
  Eye,
  EyeOff,
  CheckCircle2,
  Circle,
  Compass,
  Sparkles,
  ArrowRight,
  Check,
  ShieldCheck,
  BookOpen,
  Baby,
  GraduationCap,
  School,
  Users,
  AlertCircle,
  Clock
} from 'lucide-vue-next'

const router = useRouter()
const route = useRoute()
const { loginTeacher, registerTeacher } = useAuth()
const { alertInfo } = useModalDialog()

// 'login' | 'register'
const mode = ref('login')
const showPassword = ref(false)
const isLoading = ref(false)
const errorMessage = ref('')
const successMessage = ref('')
const sessionExpiredNotice = ref(false)

// Áreas de atuação exigidas pelo usuário
const availableAreas = [
  { id: 'Educação Infantil', label: 'Educação Infantil', icon: Baby },
  { id: 'Ensino Fundamental', label: 'Ensino Fundamental', icon: School },
  { id: 'Ensino Médio', label: 'Ensino Médio', icon: GraduationCap },
  { id: 'Aulas Particulares', label: 'Aulas Particulares', icon: Users }
]

// Formulário de Login
const loginForm = reactive({
  email: '',
  password: '',
  remember: true
})

// Formulário de Cadastro
const registerForm = reactive({
  name: '',
  areas: ['Ensino Fundamental'],
  email: '',
  password: ''
})

// Regras de validação da senha de 6 dígitos contendo letras e números
const ruleExactLength = computed(() => registerForm.password.length === 6)
const ruleHasLetters = computed(() => /[a-zA-Z]/.test(registerForm.password))
const ruleHasNumbers = computed(() => /[0-9]/.test(registerForm.password))
const isPasswordValid = computed(() => ruleExactLength.value && ruleHasLetters.value && ruleHasNumbers.value)

const isFormComplete = computed(() => {
  return (
    registerForm.name.trim().length >= 3 &&
    registerForm.areas.length > 0 &&
    registerForm.email.includes('@') &&
    isPasswordValid.value
  )
})

function switchMode(newMode) {
  mode.value = newMode
  errorMessage.value = ''
  successMessage.value = ''
}

function toggleArea(areaId) {
  const index = registerForm.areas.indexOf(areaId)
  if (index >= 0) {
    // Permite desmarcar desde que não fique vazio se quiser manter pelo menos uma, ou permite livre seleção
    registerForm.areas.splice(index, 1)
  } else {
    registerForm.areas.push(areaId)
  }
}

async function handleForgotPassword() {
  await alertInfo({
    title: 'Recuperação de Senha',
    message: 'Para redefinir sua senha, solicite o link de recuperação enviado ao seu e-mail cadastrado ou entre em contato com a coordenação escolar.'
  })
}

async function handleLogin() {
  errorMessage.value = ''
  successMessage.value = ''
  isLoading.value = true

  try {
    await new Promise(r => setTimeout(r, 400)) // sensação tátil suave
    const result = await loginTeacher(loginForm.email, loginForm.password)

    if (result.success) {
      successMessage.value = `Bem-vindo(a), ${result.user.name}! Redirecionando...`
      setTimeout(() => {
        router.push('/dashboard')
      }, 500)
    } else {
      errorMessage.value = result.message || 'Credenciais inválidas. Verifique seu e-mail e senha.'
    }
  } finally {
    isLoading.value = false
  }
}

async function handleRegister() {
  errorMessage.value = ''
  successMessage.value = ''

  if (registerForm.areas.length === 0) {
    errorMessage.value = 'Selecione ao menos uma área de atuação pedagógica.'
    return
  }

  if (!isPasswordValid.value) {
    errorMessage.value = 'A senha deve conter exatamente 6 dígitos, incluindo letras e números.'
    return
  }

  isLoading.value = true

  try {
    await new Promise(r => setTimeout(r, 500))
    const result = await registerTeacher({
      name: registerForm.name,
      areas: registerForm.areas,
      email: registerForm.email,
      password: registerForm.password
    })

    if (result.success) {
      successMessage.value = `Cadastro concluído com sucesso! Bem-vindo(a), ${result.user.name}.`
      setTimeout(() => {
        router.push('/dashboard')
      }, 700)
    } else {
      errorMessage.value = result.message || 'Erro ao realizar o cadastro. Verifique os dados.'
    }
  } catch (e) {
    errorMessage.value = 'Ocorreu um erro ao realizar o cadastro. Tente novamente.'
  } finally {
    isLoading.value = false
  }
}

onMounted(() => {
  // Verifica se a sessão foi finalizada por inatividade de 2h
  if (route.query.reason === 'inactivity' || localStorage.getItem('bussola_session_expired_reason') === 'inactivity') {
    sessionExpiredNotice.value = true
    try {
      localStorage.removeItem('bussola_session_expired_reason')
    } catch (e) {}
  }

  // Se veio por query param /login?mode=register ou similar
  if (route.query.mode === 'register' || route.name === 'cadastro-professor') {
    mode.value = 'register'
  }
})
</script>

<style scoped>
@keyframes shake {
  0%, 100% { transform: translateX(0); }
  20%, 60% { transform: translateX(-4px); }
  40%, 80% { transform: translateX(4px); }
}

.animate-shake {
  animation: shake 0.3s ease-in-out;
}
</style>
