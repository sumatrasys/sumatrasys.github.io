# 04. Deployment & DNS Guide

## 1. Hosting Architecture
The entire ecosystem targets **GitHub Pages** free static hosting paired with **GitHub Releases** for binary distribution:

* **Static Hosting:** Pre-rendered Astro HTML/CSS/JS bundles (`apps/*/dist`).
* **Binary & STL Distribution:** Installers, DungBeetle26 corpora, and `URU_STL_files_v0.72.zur` reside on **GitHub Releases** (`https://github.com/sumatrasys/ZUR-URU/releases`) to keep git repositories small and bypass GitHub Pages file limits.
* **Linux ISOs (BONAIRE):** Minimal base ISOs (<1.8 GB) on GitHub Releases supplemented by P2P BitTorrent (`.torrent` / magnet links) and optional Cloudflare R2 object storage.

---

## 2. Subdomain DNS Configuration

In domain DNS settings for `sumatrasys.com` (see also root [`DNS_CONFIGURATION.md`](../DNS_CONFIGURATION.md)):

### Step 1: GitHub Organization Domain Verification
Verify `sumatrasys.com` under GitHub Org **Settings &rarr; Verified & approved domains** using the provided TXT record (`_github-challenge-sumatrasys`).

### Step 2: Apex Domain (`sumatrasys.com` & `www`)
* Four IPv4 `A` records for `@`: `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`.
* `CNAME` for `www` &rarr; `sumatrasys.github.io`.

### Step 3: Subdomain CNAME Records
| Host / Name | Type | Target / Value | Live Destination |
| :--- | :--- | :--- | :--- |
| `uru` | **CNAME** | `sumatrasys.github.io` | `https://uru.sumatrasys.com` |
| `borneo` | **CNAME** | `sumatrasys.github.io` | `https://borneo.sumatrasys.com` |
| `bonaire` | **CNAME** | `sumatrasys.github.io` | `https://bonaire.sumatrasys.com` |

> [!CAUTION]
> Never configure a wildcard `*` CNAME record for GitHub Pages to avoid subdomain takeover vulnerabilities.

---

## 3. GitHub Actions CI/CD & Multi-Repo Deployment

Because GitHub Pages allows one custom domain per repository:

1. **Parent Site (`sumatrasys.com`):**
   * Workflow: [`.github/workflows/deploy.yml`](../.github/workflows/deploy.yml)
   * Builds `npm run build:parent` and deploys `apps/parent/dist/` (**9 routes**: `/`, `/ecosystem`, `/research`, `/publications`, `/security`, `/status`, `/about`, `/contact`, `/404.html`, plus `/brand/*`, `robots.txt`, `llms.txt`, `sitemap-index.xml`, `.well-known/security.txt`, and `CNAME: sumatrasys.com`).
2. **URU Subdomain (`uru.sumatrasys.com`):**
   * Command: `npm run build:uru` outputs all **8 routes** (`/`, `/workbench`, `/downloads`, `/changelog`, `/community`, `/rnd`, `/3d-model`, `/404.html`), `/brand/*`, `/model/*` (including photos & 21-page PDF manual), `install.sh`, `robots.txt`, `llms.txt`, `sitemap-index.xml`, `.well-known/security.txt`, and `CNAME: uru.sumatrasys.com` to `apps/uru/dist/`.
   * Hosted on the `gh-pages` branch of **`sumatrasys/ZUR-URU`** with **Enforce HTTPS** enabled (leaving `main` in `ZUR-URU` reserved for the software repository). Automated cross-repo deployment in [`.github/workflows/deploy-uru.yml`](../.github/workflows/deploy-uru.yml) runs whenever `URU_DEPLOY_TOKEN` is set in repository secrets.

---

## 4. Local Production Preview Ports (Verification Reference)
During local development/verification in this workspace:
* **Parent Site Preview:** `http://localhost:4321/` (`npm run preview --workspace=@sumatra/parent -- --host 0.0.0.0 --port 4321`)
* **URU Subdomain Preview:** `http://localhost:4322/` (`npm run preview --workspace=@sumatra/uru -- --host 0.0.0.0 --port 4322`)
  * Verify routes: `/`, `/workbench`, `/downloads`, `/community`, `/rnd`, `/3d-model`, plus `/model/URU_Ship_3D_Print_Assembly_Manual.pdf`.
