# Spaceship.com DNS Configuration Guide for sumatrasys.com

This guide provides the exact DNS records to configure in your [Spaceship.com](https://spaceship.com) domain management dashboard to host `sumatrasys.com` on GitHub Pages and prepare the subdomains.

---

## 1. Domain Verification Record (GitHub Organization Level)

Before pointing traffic, verify domain ownership in your GitHub Organization (**Settings &rarr; Verified & approved domains &rarr; Add domain &rarr; `sumatrasys.com`**). GitHub will give you a TXT verification code:

| Type | Host / Name | Value | TTL |
| :--- | :--- | :--- | :--- |
| **TXT** | `_github-challenge-sumatrasys` | `[Provided by GitHub Org Settings]` | `Auto` or `3600` |

*Prevents anyone outside your organization from claiming `*.sumatrasys.com` on GitHub Pages.*

---

## 2. Parent Domain Records (`sumatrasys.com` & `www`)

In **Spaceship &rarr; Domain List &rarr; sumatrasys.com &rarr; Advanced DNS / DNS Records**:

### A. Root Domain (`@`) A Records
Point the apex domain to GitHub Pages servers (all 4 are required for redundancy):

| Type | Host / Name | Value (IPv4 Address) | TTL |
| :--- | :--- | :--- | :--- |
| **A** | `@` | `185.199.108.153` | `Auto` |
| **A** | `@` | `185.199.109.153` | `Auto` |
| **A** | `@` | `185.199.110.153` | `Auto` |
| **A** | `@` | `185.199.111.153` | `Auto` |

### B. Optional IPv6 Records (`@`)
| Type | Host / Name | Value (IPv6 Address) | TTL |
| :--- | :--- | :--- | :--- |
| **AAAA** | `@` | `2606:50c0:8000::153` | `Auto` |
| **AAAA** | `@` | `2606:50c0:8001::153` | `Auto` |
| **AAAA** | `@` | `2606:50c0:8002::153` | `Auto` |
| **AAAA** | `@` | `2606:50c0:8003::153` | `Auto` |

### B2. Recommended CAA Record (SSL Certificate Security)
Restrict TLS certificate issuance for `sumatrasys.com` and subdomains to Let's Encrypt (used by GitHub Pages):

| Type | Host / Name | Flags | Tag | Value |
| :--- | :--- | :--- | :--- | :--- |
| **CAA** | `@` | `0` | `issue` | `letsencrypt.org` |

### C. WWW Subdomain Redirect
| Type | Host / Name | Value (Target Hostname) | TTL |
| :--- | :--- | :--- | :--- |
| **CNAME** | `www` | `sumatrasys.github.io` | `Auto` |

---

## 3. Subdomain Records (URU, BORNEO, BONAIRE)

When deploying each subdomain, add one CNAME record per product line. All point to the organization's root GitHub hostname:

| Product | Type | Host / Name | Value (Target Hostname) | Resulting Live URL |
| :--- | :--- | :--- | :--- | :--- |
| **URU** | **CNAME** | `uru` | `sumatrasys.github.io` | `https://uru.sumatrasys.com` |
| **BORNEO** | **CNAME** | `borneo` | `sumatrasys.github.io` | `https://borneo.sumatrasys.com` |
| **BONAIRE** | **CNAME** | `bonaire` | `sumatrasys.github.io` | `https://bonaire.sumatrasys.com` |

> [!WARNING]
> Do NOT create a wildcard `*` CNAME record for GitHub Pages. GitHub explicitly advises against wildcard CNAMEs due to subdomain takeover security risks.

---

## 4. GitHub Pages Repository Settings

Inside the GitHub repository for `sumatrasys.com`:
1. Navigate to **Settings &rarr; Pages**.
2. Source: **GitHub Actions** (`.github/workflows/deploy.yml` deploys `apps/parent/dist` to `sumatrasys.com`).
3. Custom domain: Enter `sumatrasys.com`.
4. Wait for DNS propagation check to turn green.
5. Check **Enforce HTTPS** (GitHub will automatically provision a free Let's Encrypt SSL certificate).

For the URU subdomain (`uru.sumatrasys.com`):
- Hosted via the `gh-pages` branch of `sumatrasys/ZUR-URU` (keeping `ZUR-URU`'s `main` branch clean for the URU engine source code).
- [`.github/workflows/deploy-uru.yml`](file:///home/saleeshwsl2/VirtualSSD/Projects/Web/Sumatra/.github/workflows/deploy-uru.yml) automatically builds `apps/uru/dist` and (when `URU_DEPLOY_TOKEN` secret is configured) publishes it to `sumatrasys/ZUR-URU` (`gh-pages`) with **Custom domain = `uru.sumatrasys.com`** and **Enforce HTTPS** enabled.
