import { createRouter, createWebHashHistory } from 'vue-router'
import DashboardView from '../views/DashboardView.vue'
import RegisterView from '../views/RegisterView.vue'
import PlanningView from '../views/PlanningView.vue'
import MonitoringView from '../views/MonitoringView.vue'
import JessChatView from '../views/JessChatView.vue'
import HelpView from '../views/HelpView.vue'
import GedView from '../views/GedView.vue'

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
    path: '/ged',
    name: 'ged',
    component: GedView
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
    path: '/acompanhamento',
    name: 'acompanhamento',
    component: MonitoringView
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

router.beforeEach((to, from, next) => {
  let isLogged = false
  try {
    const raw = localStorage.getItem('bussola_auth_user')
    if (raw) {
      const user = JSON.parse(raw)
      isLogged = !!user?.isLogged
    }
  } catch (e) {}

  if (!to.meta?.isAuth && !isLogged) {
    next({ name: 'login' })
  } else {
    next()
  }
})

export default router
