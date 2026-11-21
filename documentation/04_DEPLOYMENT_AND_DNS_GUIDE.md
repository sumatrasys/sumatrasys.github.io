# 04. Deployment & Spaceship DNS Guide

## 1. Hosting Architecture
The entire ecosystem is hosted on **GitHub Pages** using GitHub's free tier, requiring zero paid hosting servers:

* **Static Hosting:** GitHub Pages serves the pre-rendered HTML/CSS/JS bundles.
* **Large File Distribution:** Binaries and installers reside on **GitHub Releases** (bypassing GitHub Pages' 1 GB repository size and 100 GB/month bandwidth soft cap).
* **Linux ISOs & Distro Images:** Handled via minimal base ISOs on GitHub Releases supplemented by **P2P BitTorrent (`.torrent`)** and optional Cloudflare R2 object storage.
* **DNS Registrar:** **Spaceship.com** manages the apex domain (`sumatrasys.com`) and routes subdomains.

---

## 2. Spaceship DNS Configuration Matrix

Login to **Spaceship.com &rarr; Domain List &rarr; sumatrasys.com &rarr; Advanced DNS**:

### Step 1: GitHub Organization Domain Verification
To prevent subdomain hijacking across repositories, add the TXT record generated under your GitHub Org (**Settings &rarr; Verified & approved domains &rarr; Add domain**):

| Record Type | Host | Target / Value | TTL |
| :--- | :--- | :--- | :--- |
| **TXT** | `_github-challenge-sumatrasingularity` | `[Provided by GitHub Settings]` | `Auto` |

### Step 2: Parent Apex Domain (`sumatrasys.com` & `www`)
Add the 4 official GitHub Pages IPv4 addresses:

| Record Type | Host | Target / Value | TTL | Notes |
| :--- | :--- | :--- | :--- | :--- |
| **A** | `@` | `185.199.108.153` | `Auto` | Primary node 1 |
| **A** | `@` | `185.199.109.153` | `Auto` | Primary node 2 |
| **A** | `@` | `185.199.110.153` | `Auto` | Primary node 3 |
| **A** | `@` | `185.199.111.153` | `Auto` | Primary node 4 |
| **CNAME** | `www` | `sumatrasingularity.github.io` | `Auto` | WWW redirect |

*(Optional) IPv6 records for `@`: `2606:50c0:8000::153`, `2606:50c0:8001::153`, `2606:50c0:8002::153`, `2606:50c0:8003::153`.*

### Step 3: Subdomain Routing
Add individual CNAME records for each sub-brand:

| Record Type | Host | Target / Value | Live Destination |
| :--- | :--- | :--- | :--- |
| **CNAME** | `uru` | `sumatrasingularity.github.io` | `https://uru.sumatrasys.com` |
| **CNAME** | `borneo` | `sumatrasingularity.github.io` | `https://borneo.sumatrasys.com` |
| **CNAME** | `bonaire` | `sumatrasingularity.github.io` | `https://bonaire.sumatrasys.com` |

> [!CAUTION]
> Never configure a wildcard `*` CNAME record for GitHub Pages. GitHub warns that wildcard CNAMEs leave subdomains vulnerable to takeover.

---

## 3. GitHub Actions CI/CD Deployment

The repository includes a ready-to-run GitHub Actions workflow at [`.github/workflows/deploy.yml`](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/.github/workflows/deploy.yml).

### Workflow Mechanics
1. **Trigger:** Fires automatically on any push to the `main` branch (or via manual `workflow_dispatch`).
2. **Environment:** Node.js 20 on `ubuntu-latest`.
3. **Execution:** Runs `npm ci` followed by `npm run build:parent`.
4. **Artifact:** Uploads `apps/parent/dist` to GitHub Pages via `actions/upload-pages-artifact@v3`.
5. **Publish:** Releases the site via `actions/deploy-pages@v4`.

### Repository Configuration in GitHub
To activate the deployment:
1. Go to your GitHub repository **Settings &rarr; Pages**.
2. Set **Build and deployment &rarr; Source** to **GitHub Actions**.
3. Set **Custom domain** to `sumatrasys.com`.
4. Once DNS verifies, enable **Enforce HTTPS** (free Let's Encrypt certificate).
