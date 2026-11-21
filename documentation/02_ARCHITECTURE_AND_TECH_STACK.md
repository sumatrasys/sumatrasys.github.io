# 02. Architecture & Tech Stack

## 1. Monorepo Organization
The project is organized as an **`npm workspaces`** monorepo:

```
Sumatra/
├── apps/
│   ├── parent/              # sumatrasys.com (Main portal & trust hub)
│   ├── uru/                 # uru.sumatrasys.com (Scaffold shell)
│   ├── borneo/              # borneo.sumatrasys.com (Scaffold shell)
│   └── bonaire/             # bonaire.sumatrasys.com (Scaffold shell)
├── packages/
│   └── ui/                  # Shared design tokens & cross-site UI components
├── documentation/           # Complete project documentation & blueprints
├── Logo/                    # Source vector and raster brand assets
├── .github/workflows/       # GitHub Actions CI/CD workflows
├── DNS_CONFIGURATION.md     # Copy-paste Spaceship DNS settings
├── package.json             # Monorepo root package manifest
└── .gitignore               # Ignored build outputs (node_modules, dist, .astro)
```

### Why This Structure?
1. **Single-Developer Velocity:** All sites share design tokens and components without publishing to an external npm registry.
2. **Community Decoupling:** If an open-source community adopts `uru` or `bonaire`, its corresponding directory inside `apps/` can be cleanly exported into an independent GitHub repository with zero rewrites.

---

## 2. Core Technologies

| Layer | Technology | Justification |
| :--- | :--- | :--- |
| **SSG Framework** | **Astro (v5.x)** | Ships 0 KB of client JavaScript by default. Delivers pure static HTML/CSS with 100/100 Lighthouse performance and instant SEO indexing. |
| **CSS Engine** | **Tailwind CSS v4** | Uses `@tailwindcss/vite` for zero-runtime utility compilation, paired with native CSS custom properties. |
| **Interactive Islands** | **Vanilla JS / Preact** | Micro-runtimes (~3 KB) used only where needed (dynamic release polling, contact form toggles). |
| **Documentation Engine** | **Astro Starlight** | Built-in Pagefind static search, syntax highlighting, and Markdown support (reserved for Phase 2 doc sites). |
| **Type Checking** | **TypeScript 5.7+** | Ensures strict component props and schema definitions across apps. |

---

## 3. Design System & Tokens (`packages/ui`)

### Color Palette
* **Canvas Background:** Deep Obsidian Slate (`#090A0F`)
* **Card Surface:** Elevated Obsidian (`#11131C`)
* **Card Surface Hover:** Active Obsidian (`#181C2B`)
* **Hairline Borders:** `rgba(255, 255, 255, 0.08)` (hover: `rgba(255, 255, 255, 0.18)`)
* **Brand Primary Anchor:** Deep Burgundy (`#430F1A` / Glow: `#6e1c2e`)
* **Semantic Product Accents:**
  * **Sumatra Parent:** Crisp Silver & Electric Cyan (`#00E5FF`)
  * **URU:** Muted Amber / Gold (`#F59E0B` — archival permanence)
  * **BORNEO:** Emerald / Teal (`#10B981` — media waveforms & DSP)
  * **BONAIRE:** Cobalt / Violet (`#8B5CF6` — kernel & OS infrastructure)

### Typography
* **UI & Headings:** `Space Grotesk` (Google Fonts) with fallbacks to system sans-serif.
* **Code, Hashes & Badges:** `JetBrains Mono` / `Fira Code`.

### Shared UI Components (`packages/ui/src/components/`)
* **`<EcosystemTopBar currentSite="..." />`:** The universal top navigation strip allowing instant jumping between `sumatrasys.com`, `uru`, `borneo`, `bonaire`, GitHub, and Status.
* **`<GlobalFooter />`:** 4-column structured footer containing company mission, ecosystem links, security resources, `/llms.txt`, and copyright.
* **`<JsonLdSeo />`:** Injects Schema.org `Organization` metadata with `owns` entries for all three products into `<head>`.
