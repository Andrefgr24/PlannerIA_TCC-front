export default {
  content: [
    "./index.html",
    "./src/**/*.{vue,js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        brand: {
          50: '#fff9f2',
          100: '#fff1e0',
          200: '#ffe2c2',
          300: '#ffd09f',
          400: '#f99f66',
          500: '#e47139', // Slogan & primary brand terracotta
          600: '#d76d1d', // Compass burnt orange
          700: '#b8461b', // Deep terracotta accent
          800: '#8f3214',
          900: '#262524', // 'BÚSSOLA' dark charcoal
        },
        bussola: {
          charcoal: '#262524',
          cream: '#fff3d8',
          sand: '#faf5ed',
          orange: '#e47139',
          amber: '#f39c24',
          terracotta: '#d76d1d',
          deep: '#b8461b',
        },
        pastel: {
          orange: '#fed7aa',
          peach: '#ffedd5',
          warm: '#fff3d8',
          sand: '#fdfbf7',
          card: '#ffffff',
          surface: '#faf7f2',
          border: '#f3ece2',
          tag: '#ffedd5',
          text: '#2d2723',
          muted: '#8c7e75',
        }
      },
      fontFamily: {
        sans: ['Plus Jakarta Sans', 'Inter', 'system-ui', 'sans-serif'],
      },
      boxShadow: {
        'soft': '0 2px 15px -3px rgba(228, 113, 57, 0.08), 0 4px 6px -2px rgba(0, 0, 0, 0.02)',
        'soft-hover': '0 10px 25px -3px rgba(228, 113, 57, 0.14), 0 4px 6px -2px rgba(0, 0, 0, 0.03)',
        'drawer': '-5px 0 25px rgba(0, 0, 0, 0.05)',
      }
    },
  },
  plugins: [],
}
