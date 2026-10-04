import { ref, computed } from 'vue'

const STORAGE_KEY = 'bussola_auth_user'
const USERS_STORAGE_KEY = 'bussola_registered_teachers'

// Usuário padrão de demonstração para facilitar testes imediatos
const DEFAULT_USER = {
  name: 'Profa. Kero Albuquerque',
  email: 'kero.albuquerque@escola.com.br',
  areas: ['Ensino Fundamental'],
  avatarInitials: 'KA',
  isLogged: true
}

// Inicializar a lista de usuários registrados se não houver
function getStoredUsers() {
  try {
    const raw = localStorage.getItem(USERS_STORAGE_KEY)
    if (raw) return JSON.parse(raw)
  } catch (e) {
    console.error('Erro ao ler usuários:', e)
  }
  return [
    {
      name: 'Profa. Kero Albuquerque',
      email: 'kero.albuquerque@escola.com.br',
      password: 'prof26',
      areas: ['Ensino Fundamental']
    }
  ]
}

function saveStoredUsers(users) {
  try {
    localStorage.setItem(USERS_STORAGE_KEY, JSON.stringify(users))
  } catch (e) {
    console.error('Erro ao salvar usuários:', e)
  }
}

// Inicializar estado reativo
const currentUser = ref(null)

function initUser() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    if (raw) {
      currentUser.value = JSON.parse(raw)
      return
    }
  } catch (e) {
    console.error('Erro ao carregar usuário atual:', e)
  }
  // Inicializa sem login ativo para que a tela de login seja apresentada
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

  const registerTeacher = (teacherData) => {
    const { name, email, password, areas } = teacherData
    const users = getStoredUsers()

    // Verifica se e-mail já existe
    const normalizedEmail = email.trim().toLowerCase()
    const existingIndex = users.findIndex(u => u.email.toLowerCase() === normalizedEmail)

    const newUser = {
      name: name.trim(),
      email: normalizedEmail,
      password: password,
      areas: areas && areas.length > 0 ? [...areas] : ['Ensino Fundamental']
    }

    if (existingIndex >= 0) {
      users[existingIndex] = newUser
    } else {
      users.push(newUser)
    }

    saveStoredUsers(users)

    // Loga automaticamente o professor cadastrado
    const loggedUser = {
      name: newUser.name,
      email: newUser.email,
      areas: newUser.areas,
      avatarInitials: getInitials(newUser.name),
      isLogged: true
    }

    currentUser.value = loggedUser
    localStorage.setItem(STORAGE_KEY, JSON.stringify(loggedUser))

    return { success: true, user: loggedUser }
  }

  const loginTeacher = (email, password) => {
    const users = getStoredUsers()
    const normalizedEmail = email.trim().toLowerCase()

    const found = users.find(
      u => u.email.toLowerCase() === normalizedEmail && u.password === password
    )

    // Se encontrou usuário ou se for o acesso demo
    if (found || (normalizedEmail === 'prof@bussola.com' && password === 'prof26')) {
      const user = found || {
        name: 'Profa. Kero Albuquerque',
        email: normalizedEmail,
        areas: ['Ensino Fundamental'],
        password: password
      }

      const loggedUser = {
        name: user.name,
        email: user.email,
        areas: user.areas || ['Ensino Fundamental'],
        avatarInitials: getInitials(user.name),
        isLogged: true
      }

      currentUser.value = loggedUser
      localStorage.setItem(STORAGE_KEY, JSON.stringify(loggedUser))
      return { success: true, user: loggedUser }
    }

    // Permitir login flexível para fins de protótipo caso o usuário queira testar qualquer senha válida
    return {
      success: false,
      message: 'E-mail ou senha incorretos. Verifique suas credenciais ou realize o cadastro.'
    }
  }

  const logoutTeacher = () => {
    if (currentUser.value) {
      currentUser.value = {
        ...currentUser.value,
        isLogged: false
      }
    }
    localStorage.removeItem(STORAGE_KEY)
  }

  return {
    currentUser,
    isAuthenticated,
    registerTeacher,
    loginTeacher,
    logoutTeacher
  }
}
