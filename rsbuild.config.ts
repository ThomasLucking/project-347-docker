import { defineConfig } from '@rsbuild/core';
import { pluginReact } from '@rsbuild/plugin-react';

// Docs: https://rsbuild.rs/config/
export default defineConfig({
  plugins: [pluginReact()],
  tools: {
    rspack: {
      // Polling uniquement si WATCH_POLL=true (bind mount Docker sous Windows)
      watchOptions:
        process.env.WATCH_POLL === 'true' ? { poll: 1000 } : undefined,
    },
  },
  output: {
    assetPrefix: '/react-todo-igortrajic/',
  },
});
