[unix]
set shell := ["bash", "-cu"]

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

# Show all available recipes
default:
    @just --list

# --- Setup & Development ---

# Install dependencies
install:
    bun install

# Start local Vite dev server
dev:
    bun run dev

# Initialize template with project details
init-template:
    bun run init:template

# --- Build & Cloudflare ---

# Build production bundle
build:
    bun run build

# Remove dist/, Vite cache, and .wrangler
clean:
    bun run clean

# Build and preview with Vite
preview: build
    bun run preview

# Preview locally with Wrangler
cf-dev: build
    bun run cf:dev

# --- Quality & Testing ---

# Run Svelte and TypeScript type-checking
check:
    bun run check

# Run Biome linter and formatter check
lint:
    bun run lint

# Auto-fix Biome lint and formatting issues
lint-fix:
    bun run lint:fix

# Lint Markdown files
lint-md:
    bun run lint:md

# Format codebase with Biome
fmt:
    bun run format

# Run unit tests (Vitest)
test:
    bun run test

# Run unit tests in watch mode
test-watch:
    bun run test:watch

# Run end-to-end tests (Playwright)
test-e2e:
    bun run test:e2e

# Run Playwright E2E tests in interactive UI mode
test-e2e-ui:
    bun run test:e2e:ui

# Run Lighthouse CI audit
audit-lhci:
    bun run audit:lhci

# Run full verification gate
verify: check lint deps-deadcode test build

# Verify and deploy to Cloudflare Workers
deploy: verify
    bun run cf:deploy

# --- Dependency Management ---

deps-add +args:
    bun add {{args}}

deps-remove +args:
    bun remove {{args}}

deps-audit:
    bun run deps:audit

deps-check:
    bun run deps:check

deps-unused:
    bun run deps:unused

deps-deadcode:
    bun run deps:deadcode

deps-why pkg:
    bun run deps:why {{pkg}}

deps-info pkg:
    bun run deps:info {{pkg}}

deps-list:
    bun run deps:list

deps-tree:
    bun run deps:tree

deps-untrusted:
    bun run deps:untrusted

deps-update:
    bun run deps:update

deps-verify:
    bun run deps:verify

deps-reinstall:
    bun run deps:reinstall

deps-cache-clear:
    bun run deps:cache:clear
