# 0001: Local-First OPFS SQLite WASM Architecture

- **Status:** Accepted
- **Date:** 2027-01-01

## Context

This repository (`cloudflare/2-local-sqlite`, Tree 2 of 4) extends `cloudflare/1-local` with a relational on-device database (`@sqlite.org/sqlite-wasm`) and off-main-thread encrypted backups while keeping zero backend runtime and zero COOP/COEP headers.

## Decision

1. **Static Asset Delivery:** Deploy as a Svelte 5 Single Page Application on Cloudflare Workers Static Assets (`not_found_handling: "single-page-application"`) with `.wasm` precached via Workbox (`vite-plugin-pwa`).
2. **OPFS SQLite Without COOP/COEP:** Run SQLite WASM in a dedicated ES module Web Worker (`src/client/shared/db/db.worker.ts`) using `opfs-sahpool` VFS with automatic `:memory:` fallback when OPFS is unavailable.
3. **Multi-Tab Coordination:** Use Web Locks (`navigator.locks`) leader-tab election + `BroadcastChannel` RPC in `src/client/shared/db/sqlite.ts` so only one leader worker holds exclusive OPFS handles, with automatic failover on tab close.
4. **Encrypted Portable Backups:** Run `PBKDF2-SHA256` (600,000 iterations) + `AES-GCM` (256-bit) encryption/decryption inside a dedicated Web Crypto Worker (`src/client/shared/storage/crypto.worker.ts`), validating SQLite headers and `PRAGMA quick_check` before persisting imports via `poolUtil.importDb()`.
5. **Strict Content Security Policy:** Allow `'wasm-unsafe-eval'` in `script-src` for WebAssembly compilation only, keep `style-src 'self'` (zero `'unsafe-inline'`), `worker-src 'self'`, zero COOP/COEP headers, and isolate `/*.svg` under `default-src 'none'; sandbox`.

## Consequences

- **Positive:** Relational SQLite persistence, instant multi-tab sync, encrypted portable backups, offline resilience, and zero third-party embed breakage from COOP/COEP.
- **Trade-offs:** Browser storage remains device-local unless exported; upgrade to `cloudflare/3-backend-server` when server-side APIs or cross-device sync are required.
