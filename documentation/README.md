# Sumatra Singularity: Master Documentation Index

Welcome to the internal engineering documentation for **Sumatra Singularity** (`sumatrasys.com`) and its multi-subdomain software ecosystem.

If a chat session ends abruptly, any new session or developer can immediately resume exact context from these files.

---

## Documentation Structure

| Document | Purpose |
| :--- | :--- |
| **[01_PROJECT_OVERVIEW.md](./01_PROJECT_OVERVIEW.md)** | Core studio vision, system-building philosophy, sub-brand definitions (URU, BORNEO, BONAIRE), industry domains, and 7 URU R&D frontiers. |
| **[02_ARCHITECTURE_AND_TECH_STACK.md](./02_ARCHITECTURE_AND_TECH_STACK.md)** | Monorepo layout, Astro v5 static-first architecture, Tailwind CSS v4 tokens, URU 5-theme engine (4 dark accents + light theme), and `@sumatra/ui`. |
| **[03_CURRENT_STATUS_AND_CODEBASE_MAP.md](./03_CURRENT_STATUS_AND_CODEBASE_MAP.md)** | Full inventory of the **9 parent routes**, **8 URU subdomain routes**, every component/asset, and exact recent UX decisions. |
| **[04_DEPLOYMENT_AND_DNS_GUIDE.md](./04_DEPLOYMENT_AND_DNS_GUIDE.md)** | GitHub Pages multi-repo subdomain deployment, DNS setup, `CNAME` preservation, and local preview ports (`4321` / `4322`). |
| **[05_ROADMAP_AND_NEXT_STEPS.md](./05_ROADMAP_AND_NEXT_STEPS.md)** | Immediate checklist to resume: GitHub repo/Giscus activation, STL `.zur` release upload, Tier 3 benchmark data, and BORNEO/BONAIRE builds. |

---

## Quick Resume Checklist for New Sessions

```bash
# 1. Check git status & recent commits
git status -s && git log -n 5 --oneline

# 2. Verify clean builds across parent & URU
npm run build:parent && npm run build:uru

# 3. Launch local production previews (if background daemons are stopped)
npm run preview --workspace=@sumatra/parent -- --host 0.0.0.0 --port 4321
npm run preview --workspace=@sumatra/uru -- --host 0.0.0.0 --port 4322
```
