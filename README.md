# Sumatra Singularity — Web Ecosystem Monorepo

> Independent systems-engineering studio & applied open-source software R&D laboratory.

This repository houses the source code for the **Sumatra Singularity** web ecosystem: the parent anchor portal (`sumatrasys.com`), shared design system (`@sumatra/ui`), the multi-page **URU / ZUR-URU** subdomain portal (`uru.sumatrasys.com`), and sub-brand scaffolds for **BORNEO** (`borneo.sumatrasys.com`) and **BONAIRE** (`bonaire.sumatrasys.com`).

---

## Complete Project Documentation

All architecture decisions, current implementation maps, DNS/deployment configuration, and step-by-step resumption instructions are kept up-to-date in **[`documentation/`](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation)**:

1. **[01. Project Overview & Brand Identity](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/01_PROJECT_OVERVIEW.md)** — Engineering philosophy, sub-brand ecosystem (URU, BORNEO, BONAIRE), industry expansion vectors, and R&D frontiers.
2. **[02. Architecture & Tech Stack](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/02_ARCHITECTURE_AND_TECH_STACK.md)** — Monorepo workspaces, Astro v5, Tailwind CSS v4, multi-theme tokens (including light mode), and shared `@sumatra/ui` components.
3. **[03. Current Status & Codebase Map](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/03_CURRENT_STATUS_AND_CODEBASE_MAP.md)** — Complete map of all 7 parent routes, all 6 URU subdomain routes, static assets, interactive components, and recent UI/content updates.
4. **[04. Deployment & DNS Guide](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/04_DEPLOYMENT_AND_DNS_GUIDE.md)** — GitHub Pages hosting strategy, subdomain DNS routing, and CI/CD workflows.
5. **[05. Roadmap & Resumption Checklist](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/05_ROADMAP_AND_NEXT_STEPS.md)** — Exact status of remaining GitHub/Giscus integrations, BORNEO/BONAIRE expansion plans, and immediate resume commands.

---

## Local Development & Preview Quickstart

```bash
# 1. Install workspace dependencies
npm install

# 2. Run development servers
npm run dev:parent       # Parent site (sumatrasys.com)
npm run dev:uru          # URU subdomain (uru.sumatrasys.com)

# 3. Production builds
npm run build:parent     # Outputs static site to apps/parent/dist (8 routes incl. 404)
npm run build:uru        # Outputs static site to apps/uru/dist (8 routes incl. changelog & 404)
npm run build            # Build all workspaces

# 4. Run local production previews (if preview servers are stopped)
npm run preview --workspace=@sumatra/parent -- --host 0.0.0.0 --port 4321
npm run preview --workspace=@sumatra/uru -- --host 0.0.0.0 --port 4322
```

GitHub Actions builds and deploys `apps/parent/dist` via [`.github/workflows/deploy.yml`](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/.github/workflows/deploy.yml) and `apps/uru/dist` via [`.github/workflows/deploy-uru.yml`](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/.github/workflows/deploy-uru.yml).
