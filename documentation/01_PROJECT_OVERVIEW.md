# 01. Project Overview & Brand Identity

## 1. Executive Summary
**Sumatra Singularity** (`sumatrasys.com`) is an independent systems-engineering and open-source software R&D studio. 

The studio positions itself as an architectural anchor and trust hub, building deterministic, high-efficiency, bare-metal software tools while conducting long-term theoretical computing research.

### Core Philosophy ("Civil Engineering for Software")
* **Deterministic & Self-Contained:** Identical inputs yield bit-for-bit identical outputs. Formats remain parseable decades from now without cloud lock-in.
* **Bare-Metal Performance:** Systems-level languages (Rust, C++20) with minimal dependencies; no Electron runtimes, no garbage-collector pauses, and zero telemetry.
* **Verifiable Cryptographic Trust:** Every released binary ships with reproducible build attestations, Sigstore Cosign signatures, and public SHA-256 manifests.

---

## 2. Multi-Brand Ecosystem Hierarchy

Rather than purchasing disparate domains, the ecosystem operates under **subdomains** sharing a root domain (`sumatrasys.com`), hosted for free on **GitHub Pages** with binaries distributed via **GitHub Releases** and P2P Torrents:

```
                          ┌──────────────────────────┐
                          │   Sumatra Singularity    │
                          │     (sumatrasys.com)     │
                          │   Parent Anchor & Hub    │
                          └────────────┬─────────────┘
                                       │
         ┌─────────────────────────────┼─────────────────────────────┐
         ▼                             ▼                             ▼
┌──────────────────┐          ┌──────────────────┐          ┌──────────────────┐
│       URU        │          │      BORNEO      │          │     BONAIRE      │
│(uru.sumatrasys)  │          │(borneo.sumatrasys│          │(bonaire.sumatrasy│
│                  │          │                  │          │                  │
│Archiving & File  │          │Media Transcoding │          │Minimal Linux OS  │
│Management (.ur)  │          │& Spectral DSP    │          │Distribution      │
└──────────────────┘          └──────────────────┘          └──────────────────┘
```

### Sub-Brand Profiles

#### A. URU (`uru.sumatrasys.com`)
* **Domain:** Archival formats and high-integrity storage utilities.
* **Core Technology:** Rust core with zero unsafe blocks.
* **Key Offerings:** `.ur` / `ZUR` deterministic container specifications, bit-rot self-healing with Reed-Solomon codes, magic-byte header parsers.
* **Distribution:** Static binaries via GitHub Releases, package managers (Winget, Scoop, Homebrew), and in-browser WASM demo.

#### B. BORNEO (`borneo.sumatrasys.com`)
* **Domain:** High-throughput audio, video, and spatial media processing.
* **Core Technology:** C++20, SIMD vectorization, Vulkan compute shaders.
* **Key Offerings:** Automated codec pipelines, spectral audio DSP, hardware-accelerated transcoding (AV1, ProRes), batch CLI builders.
* **Distribution:** Static portable binaries and containers on `ghcr.io`.

#### C. BONAIRE (`bonaire.sumatrasys.com`)
* **Domain:** Modern, reproducible, minimal Linux distribution.
* **Core Technology:** Linux hardened LTS kernel, reproducible userspace, zero telemetry.
* **Key Offerings:** Fast boot times, minimal base install (<1.8 GB), containerized development workflows.
* **Distribution Challenge & Strategy:** GitHub Releases enforces a 2 GB per-file asset limit. Bonaire bypasses this via:
  1. A minimal base/netinstaller ISO image under 1.8 GB on GitHub Releases.
  2. Decentralized P2P BitTorrent (`.torrent` / magnet links) for full desktop environment images.
  3. Optional free Cloudflare R2 object storage (10 GB free tier, zero egress fees).

---

## 3. Frontier Research & Publications

Beyond immediate production software, Sumatra Singularity conducts theoretical R&D:
* **Balanced Ternary Logic:** Symmetric three-state logic (-1, 0, +1) providing mathematical symmetry, simple negation, and reduced wire switching losses.
* **Nonary Architectures:** Base-9 grouping of trits for memory compaction.
* **Monograph:** *The Silicon Nervous System: Foundations for Autonomous & Resilient Computing* — exploring computing resilience when centralized SaaS clouds and hyper-scale infrastructure fail.
