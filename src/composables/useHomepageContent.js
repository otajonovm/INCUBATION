import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import { normalizeContent } from '../utils/textNormalize'

const navItem = (t, key, to) => ({ key, label: t(`nav.items.${key}`), to })

export const useHomepageContent = () => {
  const { t, tm, locale } = useI18n()

  const content = computed(() => {
    const tasksPoints = tm('homePage.tasks.points')
    const statsDescription = tm('homePage.stats.description')
    const normalize = locale.value === 'uz' ? normalizeContent : (value) => value

    return normalize({
      nav: {
        links: [
          { key: 'home', label: t('nav.home'), to: '/' },
          {
            key: 'department',
            label: t('nav.department'),
            children: [
              navItem(t, 'about', '/about'),
              navItem(t, 'structure', '/structure'),
              navItem(t, 'areas', '/areas'),
              navItem(t, 'services', '/services'),
            ],
          },
          {
            key: 'activity',
            label: t('nav.activity'),
            children: [
              navItem(t, 'labs', '/labs'),
              navItem(t, 'projects', '/projects'),
              navItem(t, 'professors', '/professors'),
              navItem(t, 'portfolio', '/portfolio'),
              navItem(t, 'conferences', '/conferences'),
            ],
          },
          {
            key: 'directions',
            label: t('nav.directions'),
            children: [
              navItem(t, 'incubation', '/incubation'),
              navItem(t, 'research', '/research'),
              navItem(t, 'commercialization', '/commercialization'),
              navItem(t, 'journals', '/journals'),
            ],
          },
          {
            key: 'partners',
            label: t('nav.partners'),
            children: [
              navItem(t, 'partners', '/partners'),
              navItem(t, 'search', '/search'),
            ],
          },
          { key: 'contact', label: t('nav.contact'), to: '/contact' },
        ],
        brand: t('nav.brand'),
        brandSubtitle: t('nav.brandSubtitle'),
        cta: t('nav.cta'),
        ctaTo: '/contact',
      },
      hero: {
        badge: t('homePage.hero.badge'),
        title: t('homePage.hero.title'),
        description: t('homePage.hero.description'),
        primaryCta: t('homePage.hero.primaryCta'),
        secondaryCta: t('homePage.hero.secondaryCta'),
      },
      stats: {
        title: t('homePage.stats.title'),
        description: Array.isArray(statsDescription) ? statsDescription : [],
        cta: t('homePage.stats.cta'),
      },
      news: {
        title: t('homePage.news.title'),
        viewAll: t('homePage.news.viewAll'),
        items: [],
      },
      tasks: {
        title: t('homePage.tasks.title'),
        points: Array.isArray(tasksPoints) ? tasksPoints : [],
      },
      footer: {
        description: t('homePage.footer.description'),
        cta: t('homePage.footer.cta'),
        quickLinksTitle: t('homePage.footer.quickLinksTitle'),
        quickLinks: [
          navItem(t, 'about', '/about'),
          navItem(t, 'structure', '/structure'),
          navItem(t, 'labs', '/labs'),
          navItem(t, 'projects', '/projects'),
          navItem(t, 'conferences', '/conferences'),
          navItem(t, 'partners', '/partners'),
        ],
        directionsTitle: t('homePage.footer.directionsTitle'),
        directionLinks: [
          navItem(t, 'incubation', '/incubation'),
          navItem(t, 'research', '/research'),
          navItem(t, 'commercialization', '/commercialization'),
          navItem(t, 'journals', '/journals'),
          navItem(t, 'services', '/services'),
        ],
        contactTitle: t('homePage.footer.contactTitle'),
        socialTitle: t('homePage.footer.socialTitle'),
        copyright: t('homePage.footer.copyright', { year: new Date().getFullYear() }),
      },
    })
  })

  return {
    content,
  }
}
