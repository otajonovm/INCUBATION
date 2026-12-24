import { defineConfig, loadEnv } from 'vite'
import vue from '@vitejs/plugin-vue'
import tailwindcss from '@tailwindcss/vite'

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')
  const supabaseUrl = (env.VITE_SUPABASE_URL || '').trim()
  const supabaseAnonKey = (env.VITE_SUPABASE_ANON_KEY || '').trim()

  if (mode === 'production' && (!supabaseUrl || !supabaseAnonKey)) {
    throw new Error(
      'Production build uchun VITE_SUPABASE_URL va VITE_SUPABASE_ANON_KEY kerak. Ularni Vercel Environment Variables ichiga qo‘shing.',
    )
  }

  return {
    plugins: [vue(), tailwindcss()],
  }
})
