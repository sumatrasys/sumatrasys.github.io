# 03. Current Status & Codebase Map

## 1. Completion State (Phase 1 Completed)

The parent website (`sumatrasys.com`) has been built out across all 6 core routes defined in the project discussion blueprint:

| Route | File Path | Status | Key Features |
| :--- | :--- | :--- | :--- |
| **`/`** | `apps/parent/src/pages/index.astro` | ✅ Complete | Atmospheric hero, 4-pillar ribbon, 3-Card Ecosystem Grid, 3-point Engineering Manifesto, Frontier Research teaser, dynamic releases feed table. |
| **`/ecosystem`** | `apps/parent/src/pages/ecosystem.astro` | ✅ Complete | 3-tier system interop diagram (Bonaire &rarr; URU &rarr; Borneo), side-by-side comparison matrix, Q1–Q3 2027 roadmap. |
| **`/research`** | `apps/parent/src/pages/research.astro` | ✅ Complete | Balanced Ternary (-1, 0, +1), Nonary memory compaction, *The Silicon Nervous System* monograph abstract. |
| **`/about`** | `apps/parent/src/pages/about.astro` | ✅ Complete | Studio founding mission, core tenets, decentralized community governance via NS delegation. |
| **`/security`** | `apps/parent/src/pages/security.astro` | ✅ Complete | Sigstore/Cosign verification policy, official PGP public key block & fingerprint (`3F9A...`), private vulnerability disclosure policy. |
| **`/contact`** | `apps/parent/src/pages/contact.astro` | ✅ Complete | Interactive 2-category triage router (bug reporting vs. privacy-shielded Web3Forms inquiry relay). |

### Machine-Readable & SEO Assets
* **Sitemap:** Configured via `@astrojs/sitemap` in `apps/parent/astro.config.mjs`. Automatically generates `sitemap-index.xml` and `sitemap-0.xml` during `npm run build:parent`.
* **Robots:** `apps/parent/public/robots.txt` points directly to `https://sumatrasys.com/sitemap-index.xml`.
* **AI Readiness:** `apps/parent/public/llms.txt` provides clean markdown specifications of the studio and product lines for AI coding tools.
* **CNAME:** `apps/parent/public/CNAME` contains `sumatrasys.com`.
### Subdomain Status: URU (`apps/uru` — `uru.sumatrasys.com`)
* **Status:** ✅ Complete Production Subdomain Portal.
* **Component Architecture:**
  - `Hero.astro`: Headline, badging, smart OS detection, quick install snippet.
  - `AdvisoryBanner.astro`: Pre-1.0 beta warning, zero-telemetry guarantee, 3-2-1 backup hygiene advisory.
  - `TriadPillars.astro`: Deep architecture breakdown of URU Engine (Pillar 1), ZUR Container (Pillar 2), and DungBeetle26 (Pillar 3).
  - `TerminalSimulator.astro`: 5 interactive simulated terminal operations (`uru a`, `uru mount`, `uru scrub`, `uru diff`, `uru bench`).
  - `BenchmarkMatrix.astro`: Tier 1 Basic (982.9 MB), Tier 2 Standard (8.86 GB), and Flash SSD Longevity (WAF=1.00) matrices.
  - `FileInspector.astro`: In-browser client-side magic-byte header inspection, real-time SHA-256 calculation via Web Crypto API, and FastCDC boundary simulation.
  - `ContainerSpec.astro`: 64-byte binary header anatomy, Little-Endian layout, Cauchy Reed-Solomon parity stripes, and ML-KEM-1024 quantum seal.
  - `CryptoVerification.astro`: Verification commands for SHA-256 checksums, Sigstore Cosign attestations, and official GPG/PGP signatures.
  - `DownloadSelector.astro`: 3-stage cascading download picker (OS -> Arch -> Package) with live hash copying, install command previews, and direct download cards.
  - `CommunityCall.astro`: Open call for Linux (Slint) & macOS (Cocoa) GUI developers, plus GitHub Sponsors support.
  - `DownloadPersonaModal.astro`: Frictionless pre-download persona and context selection modal (saved to localStorage with direct bypass option).
* **CNAME:** `apps/uru/public/CNAME` configured for `uru.sumatrasys.com`.
* **Build Script:** `npm run build:uru` builds static output to `apps/uru/dist/` with sitemap.

---

## 2. Directory Tree & File Responsibilities

```
Sumatra/
├── .github/
│   └── workflows/
│       └── deploy.yml              # CI/CD workflow deploying apps/parent/dist to GitHub Pages
│
├── apps/
│   ├── parent/                     # sumatrasys.com production site
│   │   ├── public/
│   │   │   ├── brand/              # Official SVG & PNG logos and banners
│   │   │   ├── CNAME               # sumatrasys.com
│   │   │   ├── llms.txt            # Machine-readable overview for LLMs
│   │   │   └── robots.txt          # Crawler rules & sitemap pointer
│   │   ├── src/
│   │   │   ├── layouts/
│   │   │   │   └── Layout.astro    # Master HTML shell (meta, fonts, navbar, footer)
│   │   │   ├── pages/              # The 6 core routes
│   │   │   └── styles/
│   │   │       └── global.css      # Tailwind v4 import & token linkage
│   │   ├── astro.config.mjs        # Astro configuration with sitemap integration
│   │   ├── package.json            # @sumatra/parent manifest
│   │   └── tsconfig.json           # Strict TypeScript configuration
│   │
│   ├── uru/                        # uru.sumatrasys.com scaffold
│   │   ├── public/CNAME            # uru.sumatrasys.com
│   │   └── src/pages/index.astro   # Preview landing page
│   │
│   ├── borneo/                     # borneo.sumatrasys.com scaffold
│   │   ├── public/CNAME            # borneo.sumatrasys.com
│   │   └── src/pages/index.astro   # Preview landing page
│   │
│   └── bonaire/                    # bonaire.sumatrasys.com scaffold
│       ├── public/CNAME            # bonaire.sumatrasys.com
│       └── src/pages/index.astro   # Preview landing page with checksums & ISO info
│
├── packages/
│   └── ui/                         # Shared UI workspace
│       └── src/
│           ├── components/
│           │   ├── EcosystemTopBar.astro   # Universal top switcher
│           │   ├── GlobalFooter.astro      # Universal 4-column footer
│           │   └── JsonLdSeo.astro         # Structured JSON-LD schema
│           └── tokens.css          # CSS variables & dark palette tokens
│
├── documentation/                  # Comprehensive project guides
├── Logo/                           # Source vectors & brand images
├── DNS_CONFIGURATION.md            # Spaceship DNS instructions
├── package.json                    # Monorepo root manifest
└── .gitignore                      # Git exclusions
```
