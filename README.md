# trovly-landing

Marketing landing page for [Trovly](https://trovlyai.us). A single
static `index.html`, hosted on Cloudflare Pages with DNS through
Cloudflare.

## Local dev

Two options:

```sh
# 1. Just open the file
open index.html

# 2. Serve via Docker (matches the Cloudflare Pages preview environment)
make dev
# → http://localhost:8080
```

## Deploys

- **Production:** `main` branch → auto-deploys to `trovlyai.us` via
  Cloudflare Pages.
- **Previews:** every other branch gets a unique
  `*.pages.dev` preview URL automatically.

## CI

GitHub Actions runs on every PR (`.github/workflows/ci.yml`):

- HTML validation (`htmlhint`)
- Link check (`lychee`)

## Brand

Light cream background `#fef9f0`, warm dark text `#1f1612`,
gold-coral-pink sunrise gradient (`#fbbf24 → #ea580c → #db2777`),
Outfit (Google Fonts).
