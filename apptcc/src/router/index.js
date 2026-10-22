import { createRouter, createWebHashHistory } from 'vue-router'
import DashboardView from '../views/DashboardView.vue'
import RegisterView from '../views/RegisterView.vue'
import PlanningView from '../views/PlanningView.vue'
import MonitoringView from '../views/MonitoringView.vue'
import JessChatView from '../views/JessChatView.vue'
import HelpView from '../views/HelpView.vue'
import GedView from '../views/GedView.vue'

import ClassesView from '../views/ClassesView.vue'
import StudentsView from '../views/StudentsView.vue'
import PlanningStudioView from '../views/PlanningStudioView.vue'
import PortalsView from '../views/PortalsView.vue'
import AuthView from '../views/AuthView.vue'

const routes = [
  {
    path: '/',
    redirect: () => {
      try {
        const raw = localStorage.getItem('bussola_auth_user')
        if (raw) {
          const user = JSON.parse(raw)
          if (user?.isLogged) return '/dashboard'
        }
      } catch (e) {}
      return '/login'
    }
  },
  {
    path: '/login',
    name: 'login',
    component: AuthView,
    meta: { isAuth: true }
  },
  {
    path: '/cadastro-professor',
    name: 'cadastro-professor',
    component: AuthView,
    meta: { isAuth: true }
  },
  {
    path: '/dashboard',
    name: 'dashboard',
    component: DashboardView
  },
  {
    path: '/turmas',
    name: 'turmas',
    component: ClassesView
  },
  {
    path: '/estudantes',
    name: 'estudantes',
    component: StudentsView
  },
  {
    path: '/cadastrar',
    name: 'cadastrar',
    component: RegisterView
  },
  {
    path: '/planejar',
    name: 'planejar',
    component: PlanningView
  },
  {
    path: '/planejar/estudio/:id?',
    name: 'estudio-planejamento',
    component: PlanningStudioView
  },
  {
    path: '/ged',
    name: 'ged',
    component: GedView
  },
  {
    path: '/acompanhamento',
    name: 'acompanhamento',
    redirect: '/forum'
  },
  {
    path: '/forum',
    name: 'forum',
    component: PortalsView
  },
  {
    path: '/jess',
    name: 'jess',
    component: JessChatView
  },
  {
    path: '/ajuda',
    name: 'ajuda',
    component: HelpView
  }
]

const router = createRouter({
  history: createWebHashHistory(),
  routes
})

const INACTIVITY_TIMEOUT_MS = 2 * 60 * 60 * 1000

router.beforeEach((to, from, next) => {
  let isLogged = false
  let isExpired = false

  try {
    const raw = localStorage.getItem('bussola_auth_user')
    const lastActivityStr = localStorage.getItem('bussola_last_activity')

    if (raw) {
      const user = JSON.parse(raw)
      isLogged = !!user?.isLogged

      if (lastActivityStr) {
        const lastActivity = Number(lastActivityStr)
        if (lastActivity && Date.now() - lastActivity > INACTIVITY_TIMEOUT_MS) {
          isExpired = true
        }
      }
    }
  } catch (e) {}

  // Se a sessão expirou por inatividade (> 2h sem interação)
  if (isExpired) {
    try {
      localStorage.removeItem('bussola_auth_user')
      localStorage.removeItem('bussola_last_activity')
      localStorage.setItem('bussola_session_expired_reason', 'inactivity')
    } catch (e) {}

    if (to.path !== '/login') {
      return next({ path: '/login', query: { reason: 'inactivity' } })
    }
  }

  if (!to.meta?.isAuth && !isLogged) {
    next({ name: 'login' })
  } else {
    // Registra atividade ao navegar logado
    if (isLogged) {
      try {
        localStorage.setItem('bussola_last_activity', String(Date.now()))
      } catch (e) {}
    }
    next()
  }
})

export default router
