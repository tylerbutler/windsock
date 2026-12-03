import { defineConfig } from 'astro/config';
import expressiveCode from 'astro-expressive-code';

import cloudflare from '@astrojs/cloudflare';

export default defineConfig({
  site: 'https://tylerbutler.github.io/windsock',
  integrations: [expressiveCode()],
  adapter: cloudflare(),
});
