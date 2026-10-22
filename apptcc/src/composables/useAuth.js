import { ref, computed } from 'vue'
import { authApi } from '../services/api'

const STORAGE_KEY = 'bussola_auth_user'
const LAST_ACTIVITY_KEY = 'bussola_last_activity'
const SESSION_EXPIRED_KEY = 'bussola_session_expired_reason'

// 2 horas de inatividade = 2 * 60 * 60 * 1000 = 7.200.000 ms
export const INACTIVITY_TIMEOUT_MS = 2 * 60 * 60 * 1000

const currentUser = ref(null)
const sessionExpiredMessage = ref('')

let trackingInitialized = false
let checkInterval = null
let lastRecordedTime = 0

export function isSessionExpired() {
  const raw = localStorage.getItem(STORAGE_KEY)
  if (!raw) return false

  const lastActivityStr = localStorage.getItem(LAST_ACTIVITY_KEY)
  if (!lastActivityStr) return false

  const lastActivity = Number(lastActivityStr)
  if (!lastActivity || isNaN(lastActivity)) return false

  return (Date.now() - lastActivity) > INACTIVITY_TIMEOUT_MS
}

export function recordActivity(force = false) {
  const raw = localStorage.getItem(STORAGE_KEY)
  if (!raw) return

  const now = Date.now()
  // Limita a gravação no localStorage a cada 15 segundos para máxima performance
  if (force || now - lastRecordedTime > 15000) {
    lastRecordedTime = now
    localStorage.setItem(LAST_ACTIVITY_KEY, String(now))
  }
}

export function inactivateSession(reason = 'inactivity') {
  currentUser.value = null
  localStorage.removeItem(STORAGE_KEY)
  localStorage.removeItem(LAST_ACTIVITY_KEY)

  if (reason === 'inactivity') {
    localStorage.setItem(SESSION_EXPIRED_KEY, 'inactivity')
    sessionExpiredMessage.value = 'Sua sessão foi encerrada após 2 horas de inatividade. Por favor, faça login novamente.'
  } else {
    localStorage.removeItem(SESSION_EXPIRED_KEY)
    sessionExpiredMessage.value = ''
  }
}

export function checkInactivity() {
  const raw = localStorage.getItem(STORAGE_KEY)
  if (!raw) return false

  if (isSessionExpired()) {
    inactivateSession('inactivity')
    if (typeof window !== 'undefined' && !window.location.hash.includes('/login')) {
      window.location.hash = '#/login?reason=inactivity'
    }
    return true
  }
  return false
}

export function initInactivityTracking() {
  if (trackingInitialized || typeof window === 'undefined') return
  trackingInitialized = true

  const interactionEvents = ['mousemove', 'mousedown', 'keydown', 'scroll', 'touchstart', 'click']

  const onUserInteraction = () => {
    // Se a sessão expirou enquanto a tela esteve inativa, efetua logoff imediato antes de registrar atividade
    if (checkInactivity()) return
    recordActivity()
  }

  interactionEvents.forEach(eventName => {
    window.addEventListener(eventName, onUserInteraction, { passive: true })
  })

  // Ao retornar o foco para a aba ou janela, verifica na hora se excedeu as 2h
  document.addEventListener('visibilitychange', () => {
    if (!document.hidden) {
      checkInactivity()
    }
  })
  window.addEventListener('focus', () => {
    checkInactivity()
  })

  // Sincronização em tempo real entre múltiplas abas abertas no navegador
  window.addEventListener('storage', (e) => {
    if (e.key === STORAGE_KEY && !e.newValue) {
      currentUser.value = null
    }
    if (e.key === LAST_ACTIVITY_KEY && e.newValue) {
      lastRecordedTime = Number(e.newValue)
    }
  })

  // Varredura periódica a cada 30 segundos
  if (checkInterval) clearInterval(checkInterval)
  checkInterval = setInterval(() => {
    checkInactivity()
  }, 30000)
}

function initUser() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    if (raw) {
      if (isSessionExpired()) {
        inactivateSession('inactivity')
        return
      }
      currentUser.value = JSON.parse(raw)
      return
    }
  } catch (e) {
    console.error('Erro ao carregar usuário atual:', e)
  }
  currentUser.value = null
}

initUser()

function getInitials(name) {
  if (!name) return 'PR'
  const parts = name.trim().split(/\s+/)
  if (parts.length === 1) return parts[0].substring(0, 2).toUpperCase()
  return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase()
}

export function useAuth() {
  const isAuthenticated = computed(() => !!currentUser.value && currentUser.value.isLogged)

  const registerTeacher = async (teacherData) => {
    try {
      const response = await authApi.register(teacherData)
      const now = Date.now()
      const loggedUser = {
        id: response.user.id,
        uuid: response.user.uuid,
        name: response.user.name,
        email: response.user.email,
        areas: response.user.areas || ['Ensino Fundamental'],
        avatarInitials: response.user.avatarInitials || getInitials(response.user.name),
        token: response.token,
        isLogged: true,
        lastActivity: now
      }

      currentUser.value = loggedUser
      localStorage.setItem(STORAGE_KEY, JSON.stringify(loggedUser))
      localStorage.setItem(LAST_ACTIVITY_KEY, String(now))
      localStorage.removeItem(SESSION_EXPIRED_KEY)
      lastRecordedTime = now
      initInactivityTracking()

      return { success: true, user: loggedUser }
    } catch (err) {
      return {
        success: false,
        message: err.message || 'Erro ao realizar cadastro.'
      }
    }
  }

  const loginTeacher = async (email, password) => {
    try {
      const response = await authApi.login(email, password)
      const now = Date.now()
      const loggedUser = {
        id: response.user.id,
        uuid: response.user.uuid,
        name: response.user.name,
        email: response.user.email,
        areas: response.user.areas || ['Ensino Fundamental'],
        avatarInitials: response.user.avatarInitials || getInitials(response.user.name),
        token: response.token,
        isLogged: true,
        lastActivity: now
      }

      currentUser.value = loggedUser
      localStorage.setItem(STORAGE_KEY, JSON.stringify(loggedUser))
      localStorage.setItem(LAST_ACTIVITY_KEY, String(now))
      localStorage.removeItem(SESSION_EXPIRED_KEY)
      lastRecordedTime = now
      initInactivityTracking()

      return { success: true, user: loggedUser }
    } catch (err) {
      return {
        success: false,
        message: err.message || 'E-mail ou senha incorretos.'
      }
    }
  }

  const checkAuth = async () => {
    if (!currentUser.value?.token) return false
    if (checkInactivity()) return false

    try {
      const profile = await authApi.getMe()
      currentUser.value = {
        ...currentUser.value,
        ...profile,
        isLogged: true
      }
      localStorage.setItem(STORAGE_KEY, JSON.stringify(currentUser.value))
      recordActivity(true)
      return true
    } catch (e) {
      logoutTeacher()
      return false
    }
  }

  const logoutTeacher = () => {
    inactivateSession('logout')
  }

  return {
    currentUser,
    isAuthenticated,
    sessionExpiredMessage,
    registerTeacher,
    loginTeacher,
    logoutTeacher,
    checkAuth,
    checkInactivity,
    isSessionExpired,
    recordActivity,
    initInactivityTracking
  }
}
