export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: false },
  ssr: true,

  css: ['~/assets/css/main.css'],

  app: {
    head: {
      htmlAttrs: { lang: 'th' },
      title: 'อีซูซุ เซลส์ | กลุ่มชลบุรีอีซูซุ – ศูนย์จำหน่ายและบริการอีซูซุ',
      meta: [
        { charset: 'utf-8' },
        { name: 'viewport', content: 'width=device-width, initial-scale=1' },
        {
          name: 'description',
          content:
            'เว็บไซต์อย่างเป็นทางการ กลุ่มชลบุรีอีซูซุ – รถปิกอัพอีซูซุ D-Max รถอเนกประสงค์ MU-X รถบรรทุก โปรโมชั่น ข่าวสาร และนัดหมายบริการ'
        },
        { name: 'theme-color', content: '#e2001a' }
      ],
      link: [
        { rel: 'icon', type: 'image/svg+xml', href: '/favicon.svg' },
        { rel: 'preconnect', href: 'https://fonts.googleapis.com' },
        { rel: 'preconnect', href: 'https://fonts.gstatic.com', crossorigin: '' },
        {
          rel: 'stylesheet',
          href: 'https://fonts.googleapis.com/css2?family=Kanit:wght@400;500;600;700&family=Sarabun:wght@400;500;600;700&display=swap'
        }
      ]
    }
  },

  runtimeConfig: {
    dbHost: process.env.DB_HOST || 'localhost',
    dbPort: process.env.DB_PORT || '3306',
    dbUser: process.env.DB_USER || '',
    dbPassword: process.env.DB_PASSWORD || '',
    dbName: process.env.DB_NAME || '',
    dbFallback: process.env.DB_FALLBACK ?? 'true',
    public: {
      siteUrl: process.env.NUXT_PUBLIC_SITE_URL || 'https://www.isuzusales.net'
    }
  }
})
