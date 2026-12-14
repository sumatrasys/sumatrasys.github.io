# 02. Architecture & Tech Stack

## 1. Monorepo Organization
The repository is structured as an **`npm workspaces`** monorepo:

```
Sumatra/
├── apps/
│   ├── parent/              # sumatrasys.com — Full 9-route studio & research portal
│   ├── uru/                 # uru.sumatrasys.com — Full 8-route interactive portal & maker guide
│   ├── borneo/              # borneo.sumatrasys.com — Under-construction scaffold (noindex)
│   └── bonaire/             # bonaire.sumatrasys.com — Under-construction scaffold (noindex)
├── packages/
│   └── ui/                  # Shared Astro UI components & design tokens (@sumatra/ui)
├── documentation/           # Live engineering documentation & resumption guides
├── Logo/                    # Source vector, raster, and URU brand/emblem images
├── .github/workflows/       # GitHub Actions CI/CD workflows
├── DNS_CONFIGURATION.md     # Copy-paste Spaceship DNS records
├── package.json             # Monorepo root package manifest & workspace scripts
└── .gitignore               # Excluded build/cache dirs (node_modules, dist, .astro)
```

### Architectural Advantages
1. **Unified Design Language:** Shared top ecosystem bar, SEO schema, and footer components live cleanly in `packages/ui` and import directly across workspaces.
2. **Clean Extraction Path:** Every app inside `apps/*` compiles independently to its own `dist/` directory with its own `public/CNAME` and `astro.config.mjs`, making single-repo extraction trivial if needed later.

---

## 2. Core Technology Stack

| Layer | Technology | Usage & Implementation |
| :--- | :--- | :--- |
| **SSG Framework** | **Astro (v5.18+)** | Static-first rendering (`output: "static"`), near-zero baseline JS, full `@astrojs/sitemap` integration. |
| **CSS Engine** | **Tailwind CSS v4** | Zero-runtime compilation via `@tailwindcss/vite` paired with dynamic CSS custom properties. |
| **Interactive Islands** | **Vanilla JS (`is:inline`)** | Lightweight zero-dependency interactivity: client-side Web Crypto SHA-256 inspector, terminal simulator, 3-stage release selector, benchmark tier tabs, 3D BOM filter, and 5-theme palette switcher. |
| **Type Safety** | **TypeScript 5.7+** | Strict workspace `tsconfig.json` and typed component props. |

---

## 3. Design System & Multi-Theme Engine

### Parent Site Tokens (`packages/ui` & `apps/parent`)
* **Canvas Background:** Deep Obsidian Slate (`#090A0F`)
* **Card Surfaces:** `#11131C` / `#181C2B`
* **Brand Primary Anchor:** Deep Burgundy (`#430F1A`) & Electric Cyan (`#00E5FF`)
* **Typography:** `Space Grotesk` (UI/headings) + `JetBrains Mono` / `Fira Code` (technical copy, hashes, commands).

### URU Subdomain Theme Engine (`apps/uru/src/styles/global.css`)
`UruLayout.astro` provides a persistent (`localStorage: 'uru-theme'`) **5-mode theme switcher** rendered as palette dots in the header:
1. `sky` (`#38bdf8` Sky Blue dark mode)
2. `emerald` (`#10b981` Emerald Green dark mode)
3. `gold` (`#f59e0b` Amber Gold dark mode — default)
4. `purple` (`#a855f7` Purple dark mode)
5. `light` (`#f8fafc` background, `#ffffff` cards, `#0f172a` ink, `#0284c7` sky accent — comprehensive `[data-theme="light"]` CSS ruleset overriding dark backgrounds, headers, sections, text, borders, and footers)

Interactive animations include `.downloads-breathing-btn` (`@keyframes downloadsBreathing`), applying an emerald pulsing glow to the top navbar **Downloads** CTA.

---

## 4. Shared UI Package (`packages/ui/src/components/`)

* **`EcosystemTopBar.astro`:** Universal top bar linking `Sumatra Singularity`, `URU`, `BORNEO`, `BONAIRE`, `GitHub` (`https://github.com/sumatrasys`), and `Status` (`https://status.sumatrasys.com`).
* **`GlobalFooter.astro`:** Structured 4-column studio footer aligned with `Innovation & Research`, `Security & Publishing`, `Ecosystem`, and includes the prominent `❤️ Donate / Support` CTA (`https://github.com/sponsors/saleesh4u`) and `Zero-Cookie Guarantee`.
* **`JsonLdSeo.astro`:** Structured Schema.org `Organization` + `SoftwareApplication` metadata.
