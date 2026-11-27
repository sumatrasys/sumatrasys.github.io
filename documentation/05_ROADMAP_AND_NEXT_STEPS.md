# 05. Roadmap & Next Steps for Future Sessions

If this session ends unexpectedly, use this exact checklist to resume smoothly from `commit 791208b`.

---

## 1. Completed Milestones (Ready Now)
* **Parent Portal (`apps/parent` — 7 pages):** Enlarged banners (2×), `Innovation & Research` nav, `/publications` monograph & books catalog, `Contribute` button & `❤️ Donate / Support` footer CTA (`github.com/sponsors/saleesh4u`), pure GitHub Contact & Support Router (zero mock forms or dummy emails), clean PGP key block.
* **URU Portal (`apps/uru` — 8 routes incl. changelog & 404):**
  * `/` (`Hero` with reordered 4 CTAs & Smart OS Detection, `TriadPillars`, `ContainerSpec`).
  * `/workbench` (`TerminalSimulator`, `BenchmarkMatrix` with Tier 1/2/Tier 3 Extended Upcoming/WAF=1.00 + CSS bar charts, `FileInspector`).
  * `/downloads` (`DownloadSelector` + Beta Advisory, `CryptoVerification`, `DownloadPersonaModal`).
  * `/changelog` (Release timeline for URU v0.4.2-beta1, ZUR Spec v0.8.3-beta.1, DungBeetle26 v0.7.1).
  * `/community` (`DiscussionForum` + `CommunityCall`), graceful fallback replacing placeholder Giscus error.
  * `/rnd` (7 Core R&D Frontiers, Storage Equation, sponsorship tiers without monetary figures or location strings).
  * `/3d-model` (Collectible 450mm 24-part URU Ship guide, Stage A/B interactive switcher, `URU_STL_files_v0.72.zur` links marked *Uploading Soon*, 21-page PDF manual, filterable BOM, 5-stage assembly stepper, jute rigging, troubleshooting matrix `A–H`).
  * **Header, SEO & Repo Governance:** Grouped `Workbench ▾` nav dropdown + responsive mobile menu drawer, green breathing `Downloads` CTA, 5-mode theme switcher with OS light preference auto-detection, compact hover-expanding `⛵ 3D` → `⛵ 3D Print your URU`, `install.sh` preview script, `robots.txt` + `llms.txt` + `uru-og-image.png`, `.github/workflows/deploy-uru.yml`, custom `404.astro` pages, `CITATION.cff`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, and `SECURITY.md`.

---

## 2. Immediate Actions Pending External Setup (GitHub / Releases)

### A. Publish `sumatrasys/ZUR-URU` & Enable Live Giscus Discussions
* Currently `https://api.github.com/repos/sumatrasys/ZUR-URU` returns `Not Found`, and `DiscussionForum.astro` cleanly shows the GitHub Discussions launchpad without throwing Giscus errors.
* Once `sumatrasys/ZUR-URU` is pushed publicly on GitHub:
  1. Enable **Discussions** in repository settings (`Settings → Features → Discussions`).
  2. Install the official **[Giscus GitHub App](https://github.com/apps/giscus)** on `sumatrasys/ZUR-URU`.
  3. Generate the real IDs on `https://giscus.app` and set environment variables (in `.env` locally and GitHub Actions Secrets for CI builds):
     ```env
     PUBLIC_GISCUS_REPO_ID=<real_repo_node_id>
     PUBLIC_GISCUS_CATEGORY_ID=<real_category_id>
     ```
  4. Rebuild `apps/uru` (`npm run build:uru`) — `DiscussionForum.astro` will automatically mount the live interactive Giscus comment widget.

### B. Upload `URU_STL_files_v0.72.zur` & Beta Binaries to GitHub Releases
* Upload `URU_STL_files_v0.72.zur` (all 24 STL ship parts) and official URU v0.4.2-beta1 release packages/checksums under `https://github.com/sumatrasys/ZUR-URU/releases`.

### C. Push Web Ecosystem Monorepo & Configure Subdomain Deployment
* Push the local `main` branch of this repository to GitHub (`sumatrasys`) and ensure GitHub Actions workflows build/deploy both `sumatrasys.com` (`apps/parent/dist`) and `uru.sumatrasys.com` (`apps/uru/dist`).

---

## 3. Upcoming Development Phases

### Track 1: URU Refinements (`apps/uru`)
1. Populate **DungBeetle26 Tier 3 Extended (~50 GB)** benchmark metrics and SHA-256 download links in `BenchmarkMatrix.astro` & `DownloadSelector.astro` once empirical runs finish.
2. Optional: Clean up unused legacy components (`AdvisoryBanner.astro` and `ShipModelTeaser.astro`) if confirmed no longer needed, or keep archived.
3. Optional: Mount Astro Starlight docs for full `.zur` binary specification & C-ABI (`uru_api.h`) developer handbook.

### Track 2: Expand BORNEO (`apps/borneo` — `borneo.sumatrasys.com`)
* Build out multi-page media transcoding & spectral DSP site (interactive CLI command builder for AV1/ProRes/Vulkan shaders, codec benchmarks, release matrix, matching URU's multi-theme architecture).

### Track 3: Expand BONAIRE (`apps/bonaire` — `bonaire.sumatrasys.com`)
* Build out minimal OS site (<1.8 GB netinstaller ISO on GitHub Releases + `.torrent`/magnet links for full desktop ISOs, copyable SHA-256 verification commands, hardware matrix, `dd`/Ventoy/Rufus live USB guide).

---

## 4. Non-Negotiable Constraints for Future Sessions
* **Zero Telemetry:** Never add third-party analytics, tracking scripts, or cookies.
* **No Dummy Emails or Mock Forms:** All contact/partnership links must route via `https://github.com/sumatrasys` (and sponsorships to `https://github.com/sponsors/saleesh4u`).
* **Preserve `public/CNAME`:** Always keep `apps/*/public/CNAME` intact across every Astro workspace.
* **Check Browser Preview:** When previewing locally, launch daemons on `4321` (`@sumatra/parent`) and `4322` (`@sumatra/uru`) and verify builds with `npm run build:parent && npm run build:uru`.
