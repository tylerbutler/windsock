import { defineConfig } from 'astro/config';
import expressiveCode from 'astro-expressive-code';

import cloudflare from '@astrojs/cloudflare';

export default defineConfig({
  site: 'https://tylerbutler.github.io/windsock',
  compressHTML: true,
  integrations: [expressiveCode()],
  session: false,
  adapter: cloudflare({
    imageService: 'compile',
    prerenderEnvironment: 'node',
  }),
});
