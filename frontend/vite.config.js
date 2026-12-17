import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  server: {
    proxy: {
      // Forward API requests cleanly to our Native PHP server on port 8000
      '/api': {
        target: 'http://localhost:8000',
        changeOrigin: true,
      },
      // Forward /assets/images/* (hero-bg.jpg, about.jpg) to PHP too
      '/assets': {
        target: 'http://localhost:8000',
        changeOrigin: true,
      },
    },
  },
});