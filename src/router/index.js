import { createRouter, createWebHistory } from 'vue-router'
import HomeView from '../views/HomeView.vue'
import { supabase } from '../supabase'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  scrollBehavior: (to, from, savedPosition) => {
    if (savedPosition) return savedPosition
    if (to.path === from.path) return false
    return { top: 0 }
  },
  routes: [
    { path: '/', name: 'home', component: HomeView },

    { path: '/about', name: 'about', component: () => import('../views/DepartmentAboutView.vue') },
    { path: '/structure', name: 'structure', component: () => import('../views/StructureView.vue') },
    { path: '/areas', name: 'areas', component: () => import('../views/ActivityAreasView.vue') },
    { path: '/services', name: 'services', component: () => import('../views/ServicesView.vue') },
    { path: '/contact', name: 'contact', component: () => import('../views/ContactView.vue') },

    { path: '/labs', name: 'labs', component: () => import('../views/LabsView.vue') },
    { path: '/labs/:id', name: 'lab-detail', component: () => import('../views/LabDetailView.vue'), props: true },
    { path: '/professors', name: 'professors', component: () => import('../views/ProfessorsView.vue') },
    {
      path: '/professors/:id',
      name: 'professor-detail',
      component: () => import('../views/ProfessorDetailView.vue'),
      props: true,
    },
    { path: '/projects', name: 'projects', component: () => import('../views/ProjectsView.vue') },
    { path: '/projects/:id', name: 'project-detail', component: () => import('../views/ProjectDetailView.vue'), props: true },
    { path: '/portfolio', name: 'portfolio', component: () => import('../views/PortfolioView.vue') },
    { path: '/conferences', name: 'conferences', component: () => import('../views/ConferencesView.vue') },
    { path: '/partners', name: 'partners', component: () => import('../views/PartnersView.vue') },
    { path: '/search', name: 'search', component: () => import('../views/SearchView.vue') },

    { path: '/incubation', name: 'incubation', component: () => import('../views/IncubationCenterView.vue') },
    { path: '/research', name: 'research', component: () => import('../views/ResearchProjectsView.vue') },
    { path: '/journals', name: 'journals', component: () => import('../views/JournalsView.vue') },
    { path: '/commercialization', name: 'commercialization', component: () => import('../views/CommercializationView.vue') },
    {
      path: '/commercialization/:slug',
      name: 'commercialization-detail',
      component: () => import('../views/CommercializationDetailView.vue'),
    },

    { path: '/admin/login', name: 'login', component: () => import('../views/LoginView.vue') },
    {
      path: '/admin/dashboard',
      name: 'dashboard',
      component: () => import('../views/AdminDashboard.vue'),
      meta: { requiresAuth: true },
    },

    { path: '/:pathMatch(.*)*', name: 'not-found', component: () => import('../views/NotFoundView.vue') },
  ],
})

router.beforeEach(async (to) => {
  if (!to.meta.requiresAuth && to.name !== 'login') {
    return true
  }

  const { data } = await supabase.auth.getSession()
  const isAuthenticated = Boolean(data.session)

  if (to.meta.requiresAuth && !isAuthenticated) {
    return { name: 'login', query: { redirect: to.fullPath } }
  }
  if (to.name === 'login' && isAuthenticated) {
    return { name: 'dashboard' }
  }
  return true
})

export default router
