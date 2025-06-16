// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  modules: [],
  devtools: { enabled: true },
  future: {
    compatibilityVersion: 4,
  },
  compatibilityDate: '2024-04-03',
  hooks: {
    "nitro:build:before": (nitro) => {
      false;
      // ... override Nuxt layout HTML template
      // with Nitro build-time hook plugin? ...
    }
  }
})
