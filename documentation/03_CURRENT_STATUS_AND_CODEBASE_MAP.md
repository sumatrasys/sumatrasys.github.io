# 03. Current Status & Codebase Map

*Last synchronized cleanly against commit `19e78c1`.*

---

## 1. Parent Portal Status (`apps/parent` — `sumatrasys.com`)

**Status:** ✅ Complete Production Build (**9 routes** generated via `npm run build:parent`, including `/status` and `/404`).

| Route | File Path | Key Features & Recent Updates |
| :--- | :--- | :--- |
| **`/`** | `apps/parent/src/pages/index.astro` | Enlarged (2×) hero brand banner, factual deterministic systems engineering overview, project release table (`sumatrasys/ZUR-URU` `v0.4.2-beta1`, BORNEO & BONAIRE pre-release), domains, manifesto cards. Zero private registrar metadata or "Post-Collapse" terminology. |
| **`/ecosystem`** | `apps/parent/src/pages/ecosystem.astro` | 3-tier system interop (BONAIRE → URU → BORNEO), platform architectures (`Rust + C99` for URU pointing to `sumatrasys/ZUR-URU`), and cross-industry expansion matrix. |
| **`/research`** | `apps/parent/src/pages/research.astro` | Linked in navbar as **Innovation & Research**; covers Balanced Ternary (`-1, 0, +1`), Nonary compaction, hardware co-design, and deterministic systems engineering. |
| **`/publications`** | `apps/parent/src/pages/publications.astro` | Scientific Publishing & Books catalog, flagship monograph *The Silicon Nervous System*, papers, and technical preprints. |
| **`/security`** | `apps/parent/src/pages/security.astro` | Sigstore/Cosign policy, official PGP public key & copyable fingerprint (`3F9A...`), PKI rationale explanation, and GitHub Security Advisory disclosure policy (all dummy emails removed; Uid points to `https://github.com/sumatrasys`). |
| **`/status`** | `apps/parent/src/pages/status.astro` | Infrastructure & endpoint status overview (`sumatrasys.com`, `uru`, `borneo`, `bonaire`, Releases, CI Actions, RFC 9116 `/.well-known/security.txt`). |
| **`/about`** | `apps/parent/src/pages/about.astro` | Studio philosophy, independent non-corporate governance, and technical principles. |
| **`/contact`** | `apps/parent/src/pages/contact.astro` | Pure GitHub Contact & Support Router routing bug trackers (`ZUR-URU/issues`, `borneo/issues`, `bonaire/issues`), research/academic discussions, security advisories, and sponsorships directly to `https://github.com/sumatrasys` and `https://github.com/sponsors/saleesh4u` (zero mock forms or dummy emails). |
| **`/404`** | `apps/parent/src/pages/404.astro` | Custom branded 404 recovery page. |

### Parent Header & Footer Specifics
* **Brand Banner Size (`Layout.astro`):** Navbar logo doubled (`h-16 sm:h-20` in `h-[76px] sm:h-[86px]` bar); Hero page banner doubled (`h-20 sm:h-28 md:h-32`).
* **Colour Theme Switcher (`Layout.astro` & `global.css`):** 5-mode theme selector (`cyan` default, `emerald`, `amber`, `violet`, `light`) in the top-right header & mobile drawer, persisting via `sumatra-theme` in `localStorage` while preserving the original Obsidian + Cyan palette as default.
* **Top Right CTAs (`Layout.astro`):** Contains a single subtle non-highlighted **`Contribute`** link (`https://github.com/sponsors/saleesh4u`) next to `Contact` (removing the redundant duplicate GitHub button already present in `EcosystemTopBar`).
* **Footer (`GlobalFooter.astro`):** Includes **`❤️ Donate / Support`** pill button linking to `https://github.com/sponsors/saleesh4u` and Col 3 titled `Innovation & Research`.

---

## 2. URU Subdomain Status (`apps/uru` — `uru.sumatrasys.com`)

**Status:** ✅ Complete Multi-Page Subdomain Portal (**8 routes** generated via `npm run build:uru`, including `/changelog` and custom `/404`).

### URU Routes Map
| Route | File Path | Page Contents & Components |
| :--- | :--- | :--- |
| **`/`** | `apps/uru/src/pages/index.astro` | Streamlined home landing page featuring: `<Hero />`, `<TriadPillars />` (`#triad`), and `<ContainerSpec />` (`#spec`). |
| **`/workbench`** | `apps/uru/src/pages/workbench.astro` | Dedicated engineering playground moved off `/` holding: `<TerminalSimulator />` (`#terminal`), `<BenchmarkMatrix />` (`#benchmarks` — Tier 1, Tier 2, Tier 3 Extended ~50 GB Upcoming, WAF=1.00 with inline CSS bar charts), and `<FileInspector />` (`#inspector`). |
| **`/downloads`** | `apps/uru/src/pages/downloads.astro` | Dedicated release & verification page moved off `/` holding: `<DownloadSelector />` (`#downloads` — Public Beta Advisory + 3-Stage Picker + Release Packages), `<CryptoVerification />` (`#verification` — SHA-256, Cosign, PGP), and `<DownloadPersonaModal />`. |
| **`/changelog`** | `apps/uru/src/pages/changelog.astro` | Chronological release timeline covering `v0.4.2-beta1`, `.ZUR` Container Spec `v0.8.3-beta.1`, and `DungBeetle26 v0.7.1`, with GitHub Releases watch instructions. |
| **`/community`** | `apps/uru/src/pages/community.astro` | Dedicated community page moved off `/` holding: `<DiscussionForum />` (`#forum`) and `<CommunityCall />` (`#community` — Linux Slint/Wayland & macOS Cocoa GUI call + GitHub Sponsors). |
| **`/rnd`** | `apps/uru/src/pages/rnd.astro` | Detailed **Active R&D Tracks (7 Areas)**, design invariant formula, direct GitHub Sponsors emphasis & allocation pillars (monetary amounts & physical street/city locations intentionally omitted), and GitHub-routed collaboration channels. |
| **`/3d-model`** | `apps/uru/src/pages/3d-model.astro` | **Companion 3D-Printable Vessel Model**: Interactive Stage A/B build gallery, `URU_STL_files_v0.72.zur` archive download & extraction callout (`uru extract URU_STL_files_v0.72.zur`), 21-page downloadable PDF manual (`/model/URU_Ship_3D_Print_Assembly_Manual.pdf`), CoreXY/Matte PETG slicer specs, 8-group 0-support slicing matrix, filterable 24-part BOM, ballast engineering (`130–150 g` keel / `220–250 g` pedestal), 5-stage interactive assembly tabs, jute rigging guide, and troubleshooting matrix (`A–H`). |
| **`/404`** | `apps/uru/src/pages/404.astro` | Branded 404 recovery page routing visitors back to Home, Downloads, Workbench, Changelog, or GitHub. |

### URU UX, Header & Footer Specifics (`UruLayout.astro`)
* **Hero (`Hero.astro`):**
  * Headline: *"Content-Addressed Archiving. Deduplicated, Self-Healing & Post-Quantum."*
  * Emblem logo (`uru-logo.png`, `.zur` overlay removed).
  * Ordered Hero CTAs:
    1. `The URU Architecture` (`#triad`)
    2. `>_ CLI Workflow Preview` (`/workbench#terminal`)
    3. `↓ Download Release Packages` (`/downloads`)
    4. `GitHub Sponsors` (`https://github.com/sponsors/saleesh4u`)
* **Header Brand:** `ZUR-URU` (`Content-Addressed Archiver (.zur)`) without version badge next to the logo.
* **Top Navigation Order:**
  `Architecture` (`/#triad`) · `Workbench ▾` (`/workbench#terminal`, `/workbench#benchmarks`, `/workbench#inspector`) · `ZUR Spec` (`/#spec`) · `Changelog` (`/changelog`) · **`R&D Focus`** (`/rnd`) · **`Downloads`** (`/downloads` with emerald `.downloads-breathing-btn` glow) · `Discussions` (`/community`) · **`GitHub`** (`https://github.com/sumatrasys/ZUR-URU`, moved from `EcosystemTopBar` when `currentSite === 'uru'`), plus responsive mobile menu drawer.
* **Top-Right Controls:** 5-dot UI theme switcher (`sky`, `emerald`, `gold`, `purple`, `light`) with OS `prefers-color-scheme: light` first-visit detection + subtle expandable **`⛵ 3D`** button that expands on hover to **`⛵ 3D Print your URU`** (`/3d-model`).
* **SEO & Discoverability Assets (`apps/uru/public/`):** Dedicated `uru-og-image.png` (1200×630), `robots.txt`, `llms.txt`, `.well-known/security.txt`, `install.sh` (live POSIX installer fetching `v0.4.2-beta1` CLI tarballs from `sumatrasys/ZUR-URU` releases with SHA-256 verification), and `@astrojs/sitemap`.
* **Footer:** `GitHub` button pointing to `https://github.com/sumatrasys` placed under `Showcase: uru.sumatrasys.com`, clickable `Apache-2.0` / `GPL-3.0` licence links, plus cross-links to `/workbench`, `/changelog`, `/rnd`, `/3d-model`, specifications, papers, and GitHub Sponsors.
* **Community Discussions Bridge (`DiscussionForum.astro`):** Hardcoded dummy Giscus IDs (`R_kgDON` / `DIC_kwDON`) removed so visitors never see `"An error occurred: giscus is not installed on this repository"`. Live Giscus client embedding activates automatically only when real `PUBLIC_GISCUS_REPO_ID` and `PUBLIC_GISCUS_CATEGORY_ID` env vars are provided.

---

## 3. Directory Tree

```
Sumatra/
├── .github/workflows/
│   ├── deploy.yml                       # Builds & deploys apps/parent/dist to GitHub Pages
│   └── deploy-uru.yml                   # Builds & deploys apps/uru/dist to sumatrasys/ZUR-URU (gh-pages)
├── apps/
│   ├── parent/                          # sumatrasys.com (9 routes built)
│   │   ├── public/
│   │   │   ├── .well-known/security.txt # RFC 9116 disclosure file
│   │   │   ├── brand/                   # Sumatra logos & enlarged banners
│   │   │   ├── CNAME                    # sumatrasys.com
│   │   │   └── llms.txt & robots.txt
│   │   └── src/
│   │       ├── layouts/Layout.astro
│   │       ├── pages/                   # index, ecosystem, research, publications, security, status, about, contact, 404
│   │       └── styles/global.css
│   │
│   ├── uru/                             # uru.sumatrasys.com (8 routes built)
│   │   ├── public/
│   │   │   ├── .well-known/security.txt # RFC 9116 disclosure file
│   │   │   ├── brand/                   # uru-logo*.png, application-x-zur.png, etc.
│   │   │   ├── model/                   # uru-ship-rigged.jpg, uru-ship-unrigged.webp, URU_Ship_3D_Print_Assembly_Manual.pdf
│   │   │   ├── CNAME                    # uru.sumatrasys.com
│   │   │   ├── install.sh               # POSIX CLI installer with SHA-256 verification
│   │   │   └── llms.txt & robots.txt
│   │   └── src/
│   │       ├── components/              # Hero, TriadPillars, ContainerSpec, TerminalSimulator, BenchmarkMatrix,
│   │       │                            # FileInspector, DownloadSelector, CryptoVerification, DownloadPersonaModal,
│   │       │                            # DiscussionForum, CommunityCall
│   │       ├── layouts/UruLayout.astro
│   │       ├── pages/                   # index, workbench, downloads, changelog, community, rnd, 3d-model, 404
│   │       └── styles/global.css        # Dynamic accent CSS variables + [data-theme="light"] + downloadsBreathing animation
│   │
│   ├── borneo/                          # borneo.sumatrasys.com (under-construction scaffold, noindex)
│   └── bonaire/                         # bonaire.sumatrasys.com (under-construction scaffold, noindex)
│
├── packages/ui/                         # Shared UI library (@sumatra/ui)
├── documentation/                       # Resumption & architecture markdown docs
├── Logo/                                # Original brand source imagery
├── DNS_CONFIGURATION.md                 # DNS records guide
└── package.json                         # Workspace build & dev scripts
```
