# Sumatra Singularity — Web Ecosystem Monorepo

> Independent systems-engineering studio & open-source software R&D laboratory.

This repository houses the source code for the **Sumatra Singularity** web ecosystem: the parent anchor portal (`sumatrasys.com`), shared design packages, and sub-brand scaffolds for **URU**, **BORNEO**, and **BONAIRE**.

---

## Complete Project Documentation

All architecture decisions, brand guidelines, DNS records, and development blueprints are persisted in the **[`documentation/`](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation)** folder:

1. **[01. Project Overview & Brand Identity](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/01_PROJECT_OVERVIEW.md)** — Vision, sub-brand roles (URU, BORNEO, BONAIRE), and frontier research.
2. **[02. Architecture & Tech Stack](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/02_ARCHITECTURE_AND_TECH_STACK.md)** — Monorepo layout, Astro v5, Tailwind CSS v4, tokens, and typography.
3. **[03. Current Status & Codebase Map](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/03_CURRENT_STATUS_AND_CODEBASE_MAP.md)** — Completed routes, file tree, and machine-readable assets.
4. **[04. Deployment & Spaceship DNS Guide](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/04_DEPLOYMENT_AND_DNS_GUIDE.md)** — GitHub Pages setup, Spaceship DNS tables, and CI/CD.
5. **[05. Roadmap & Next Steps](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/documentation/05_ROADMAP_AND_NEXT_STEPS.md)** — Detailed instructions for continuing development in future sessions.

---

## Local Development Quickstart

```bash
# 1. Install dependencies
npm install

# 2. Run the parent website (sumatrasys.com)
npm run dev:parent

# 3. Build the parent website for production
npm run build:parent
```

The parent site builds into `apps/parent/dist` and is automatically deployed to GitHub Pages via `.github/workflows/deploy.yml`.
