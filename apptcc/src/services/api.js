const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:3000/api/v1'

function getAuthHeader() {
  try {
    const raw = localStorage.getItem('bussola_auth_user')
    if (raw) {
      const user = JSON.parse(raw)
      if (user?.token) {
        return { Authorization: `Bearer ${user.token}` }
      }
    }
  } catch (e) {}
  return {}
}

async function request(endpoint, options = {}) {
  const url = `${API_BASE_URL}${endpoint}`
  const headers = {
    'Content-Type': 'application/json',
    ...getAuthHeader(),
    ...options.headers
  }

  // Se for FormData (upload), remove Content-Type para o browser gerar o boundary
  if (options.body instanceof FormData) {
    delete headers['Content-Type']
  }

  const response = await fetch(url, { ...options, headers })

  if (!response.ok) {
    let errorData = {}
    try {
      errorData = await response.json()
    } catch (e) {}
    const error = new Error(errorData.message || errorData.error || `Erro HTTP ${response.status}`)
    error.status = response.status
    error.data = errorData
    throw error
  }

  return response.json()
}

// 1. Módulo Auth
export const authApi = {
  login: (email, password) => request('/auth/login', {
    method: 'POST',
    body: JSON.stringify({ email, password })
  }),
  register: (userData) => request('/auth/register', {
    method: 'POST',
    body: JSON.stringify(userData)
  }),
  getMe: () => request('/auth/me')
}

// 2. Módulo Dashboard
export const dashboardApi = {
  getMetrics: () => request('/dashboard/metrics'),
  getRecentPlans: () => request('/dashboard/recent-plans'),
  getAlerts: () => request('/dashboard/alerts')
}

// 3. Módulo Turmas
export const turmasApi = {
  list: () => request('/turmas'),
  create: (data) => request('/turmas', {
    method: 'POST',
    body: JSON.stringify(data)
  }),
  update: (id, data) => request(`/turmas/${id}`, {
    method: 'PUT',
    body: JSON.stringify(data)
  }),
  importStudents: (turmaId, file) => {
    const formData = new FormData()
    formData.append('turmaId', turmaId)
    formData.append('file', file)
    return request('/turmas/import-students', {
      method: 'POST',
      body: formData
    })
  },
  delete: (id) => request(`/turmas/${id}`, {
    method: 'DELETE'
  })
}

// 4. Módulo Estudantes & PEI
export const estudantesApi = {
  list: (params = {}) => {
    const query = new URLSearchParams(params).toString()
    return request(`/estudantes${query ? `?${query}` : ''}`)
  },
  getById: (id) => request(`/estudantes/${id}`),
  create: (data) => request('/estudantes', {
    method: 'POST',
    body: JSON.stringify(data)
  }),
  update: (id, data) => request(`/estudantes/${id}`, {
    method: 'PUT',
    body: JSON.stringify(data)
  }),
  delete: (id) => request(`/estudantes/${id}`, {
    method: 'DELETE'
  }),
  updateGoal: (goalId, status) => request(`/estudantes/metas/${goalId}`, {
    method: 'PATCH',
    body: JSON.stringify({ status })
  }),
  createGoal: (studentId, data) => request(`/estudantes/${studentId}/metas`, {
    method: 'POST',
    body: JSON.stringify(data)
  })
}

// 5. Módulo Score de Adaptações
export const scoreApi = {
  listByStudent: (studentId) => request(`/score/estudante/${studentId}`),
  create: (studentId, data) => request(`/score/estudante/${studentId}`, {
    method: 'POST',
    body: JSON.stringify(data)
  }),
  update: (id, data) => request(`/score/${id}`, {
    method: 'PATCH',
    body: JSON.stringify(data)
  })
}

// 6. Módulo Planejamento DUA
export const planejamentosApi = {
  list: (tipo) => request(`/planejamentos${tipo ? `?tipo=${tipo}` : ''}`),
  getById: (id) => request(`/planejamentos/${id}`),
  create: (data) => request('/planejamentos', {
    method: 'POST',
    body: JSON.stringify(data)
  }),
  updateTurma: (id, turmaId) => request(`/planejamentos/${id}/turma`, {
    method: 'PATCH',
    body: JSON.stringify({ turmaId })
  })
}

// 7. Módulo Central GED
export const gedApi = {
  list: (params = {}) => {
    const query = new URLSearchParams(params).toString()
    return request(`/ged${query ? `?${query}` : ''}`)
  },
  upload: (data, file) => {
    const formData = new FormData()
    Object.keys(data).forEach(key => {
      if (data[key] !== null && data[key] !== undefined) {
        formData.append(key, data[key])
      }
    })
    if (file) formData.append('file', file)
    return request('/ged', {
      method: 'POST',
      body: formData
    })
  },
  download: (id) => request(`/ged/${id}/download`, { method: 'POST' }),
  delete: (id) => request(`/ged/${id}`, { method: 'DELETE' })
}

// 8. Módulo Acompanhamento & Timelines
export const acompanhamentoApi = {
  listAll: () => request('/acompanhamento'),
  listByTurma: (turmaId) => request(`/acompanhamento/turma/${turmaId}`),
  listByStudent: (studentId) => request(`/acompanhamento/estudante/${studentId}`),
  create: (data) => request('/acompanhamento/registros', {
    method: 'POST',
    body: JSON.stringify(data)
  })
}

// 9. Módulo Fórum PEI
export const forumApi = {
  list: () => request('/forum'),
  create: (data) => request('/forum', {
    method: 'POST',
    body: JSON.stringify(data)
  }),
  reply: (threadId, message, role) => request(`/forum/${threadId}/respostas`, {
    method: 'POST',
    body: JSON.stringify({ message, role })
  })
}

// 10. Módulo Copiloto IA (JESS)
export const iaApi = {
  listConversations: () => request('/ia/conversas'),
  createConversation: (title, category) => request('/ia/conversas', {
    method: 'POST',
    body: JSON.stringify({ title, category })
  }),
  getMessages: (conversationId) => request(`/ia/conversas/${conversationId}/mensagens`),
  sendMessage: (conversationId, text, screenContext = null) => request(`/ia/conversas/${conversationId}/mensagens`, {
    method: 'POST',
    body: JSON.stringify({ text, screenContext })
  }),
  decodeBncc: (bncc, subject = '', classTarget = '') => request('/ia/bncc/decodificar', {
    method: 'POST',
    body: JSON.stringify({ bncc, subject, classTarget })
  }),
  parsePlanningModel: (file) => {
    const formData = new FormData()
    formData.append('file', file)
    return request('/ia/planejamento/ler-modelo', {
      method: 'POST',
      body: formData
    })
  },
  adaptPlanning: (planData, studentQuery = '', studentId = null) => request('/ia/planejamento/adaptar', {
    method: 'POST',
    body: JSON.stringify({ planData, studentQuery, studentId })
  })
}
