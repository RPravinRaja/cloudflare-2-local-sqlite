# cloudflare/2-local-sqlite

**Family:** Cloudflare (Tree 2 of 4)  
**Stack:** Svelte 5 + Tailwind v4 + Vite PWA + SQLite WASM (`opfs-sahpool`) + Drizzle + Zod + Cloudflare Workers Static Assets

## Status

| Layer                                                      | State |
| :--------------------------------------------------------- | :---: |
| Directory Scaffold                                         |  ✅   |
| Dotfiles (`.editorconfig`, `.gitattributes`, `.gitignore`) |  ✅   |
| Toolchain & App Configs                                    |  ✅   |
| Application Source                                         |  ✅   |
| Ops / CI / Deployment                                      |  ✅   |

## Prerequisites

- Bun (or Node.js LTS)
- Cloudflare Wrangler CLI (for local Worker preview and deployment)

## Environment & Local Config Files

- `.env.example` -> copy to `.env` for local Vite variables (`VITE_APP_NAME`, `VITE_APP_URL`, `VITE_CF_BEACON_TOKEN`)
- `.dev.vars.example` -> copy to `.dev.vars` if adding local Wrangler runtime variables

## Quick Start

```powershell
# 1. Copy this blueprint into a new project folder
Copy-Item -Recurse -Path .\cloudflare\2-local-sqlite -Destination ..\my-new-app
Set-Location ..\my-new-app
git init

# 2. Configure local environment template
Copy-Item .env.example .env -ErrorAction SilentlyContinue

# 3. Install, initialize names/domain, and run dev server
bun install
bun run init:template
bun run dev

# 4. Or preview locally with Cloudflare Wrangler
bun run build
bun run cf:dev
```

## Architecture Notes

- **Local-First SQLite WASM:** Runs `@sqlite.org/sqlite-wasm` inside a dedicated ES module Web Worker (`src/client/shared/db/db.worker.ts`) using `opfs-sahpool` VFS and Web Locks—persisting relational data in OPFS with **zero COOP/COEP headers** and automatic `:memory:` fallback.
- **Cross-Tab Sync & Encrypted Backups:** Syncs mutations across open tabs via `BroadcastChannel` and provides off-main-thread `PBKDF2-SHA256` + `AES-GCM` encrypted `.sqlite` export/import in Settings.
- **Strict CSP & Neutral Starter UI:** Allows `'wasm-unsafe-eval'` in `script-src` for WebAssembly only, keeps `style-src 'self'`, isolates `/*.svg` under `default-src 'none'; sandbox`, and ships neutral text-based starter UI (add your own favicon and icons in `public/`).

## Next Phase Upgrade

Upgrade to `cloudflare/3-backend-server` to add a stateless Cloudflare Worker API (`Hono`) alongside the local-first client.

## License

[MIT](LICENSE) © 2026 Pravin Raja R
