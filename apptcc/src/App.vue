<template>
  <!-- Layout de Autenticação (Login / Cadastro Fullscreen) -->
  <div v-if="isAuthRoute" class="min-h-screen w-screen overflow-y-auto bg-pastel-surface font-sans">
    <router-view v-slot="{ Component }">
      <transition name="fade" mode="out-in">
        <component :is="Component" />
      </transition>
    </router-view>
  </div>

  <!-- Layout Principal da Plataforma (Dashboard, Planejamento, etc.) -->
  <div v-else class="flex h-screen w-screen overflow-hidden bg-pastel-surface text-pastel-text font-sans relative">
    <SidebarLeft />

    <div class="flex-1 flex flex-col min-w-0 h-full overflow-hidden">
      <HeaderNav @open-onboarding="isOnboardingOpen = true" />

      <main class="flex-1 overflow-y-auto p-6 min-w-0">
        <router-view v-slot="{ Component }">
          <transition name="fade" mode="out-in">
            <component :is="Component" />
          </transition>
        </router-view>
      </main>
    </div>

    <JessFloatingWidget @open-onboarding="isOnboardingOpen = true" />

    <OnboardingModal
      :is-open="isOnboardingOpen"
      @close="isOnboardingOpen = false"
    />
  </div>

  <!-- Modal Global de Alertas e Confirmações Padronizadas -->
  <FeedbackModal />
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useAuth } from './composables/useAuth'
import SidebarLeft from './components/SidebarLeft.vue'
import HeaderNav from './components/HeaderNav.vue'
import JessFloatingWidget from './components/JessFloatingWidget.vue'
import OnboardingModal from './components/OnboardingModal.vue'
import FeedbackModal from './components/FeedbackModal.vue'

const route = useRoute()
const { initInactivityTracking } = useAuth()
const isOnboardingOpen = ref(false)
const isAuthRoute = computed(() => !!route.meta?.isAuth)

onMounted(() => {
  initInactivityTracking()
})
</script>

<style>
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.15s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>
