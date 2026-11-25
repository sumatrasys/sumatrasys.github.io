# 01. Project Overview & Brand Identity

## 1. Executive Summary
**Sumatra Singularity** (`sumatrasys.com`) is an independent systems-engineering studio and open-source software R&D laboratory (`https://github.com/sumatrasys`, Lead Researcher & Architect: `https://github.com/saleesh4u`).

The studio serves as an architectural anchor and cryptographic trust hub, designing deterministic, memory-safe, hardware-saturating software systems alongside foundational theoretical and applied research.

### Core Engineering Philosophy & Standards
* **Deterministic & Self-Contained:** Identical inputs yield bit-for-bit identical outputs. Binary formats remain self-describing and parseable across decades without proprietary SaaS lock-in.
* **Bare-Metal Efficiency:** Systems-level implementations in Rust and C++20/C99 with SIMD acceleration, eliminating bloated browser runtimes, GC stalls, and dark-pattern telemetry.
* **Zero Telemetry & Privacy-First Communication:** Zero third-party analytics, zero tracking cookies, zero dummy email exposure—all public collaboration, issue triage, security disclosures, and sponsorship inquiries route transparently through GitHub (`https://github.com/sumatrasys` and `https://github.com/sponsors/saleesh4u`).
* **Verifiable Cryptographic Trust:** Reproducible release artifacts accompanied by SHA-256 manifests, Sigstore Cosign attestations, and master PGP public signatures.

---

## 2. Multi-Brand Ecosystem Hierarchy

All product lines operate under subdomains of `sumatrasys.com`, built inside one workspace monorepo and deployed cleanly to GitHub Pages with artifacts distributed via GitHub Releases:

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
│ZUR-URU Archival  │          │Media Transcoding │          │Minimal Linux OS  │
│& Storage Engine  │          │& Spectral DSP    │          │Distribution      │
└──────────────────┘          └──────────────────┘          └──────────────────┘
```

### Sub-Brand Profiles

#### A. ZUR-URU (`uru.sumatrasys.com`) — *Production Multi-Page Portal Complete*
* **Domain:** Next-generation compression, content-addressed archival containers, and flash endurance engineering.
* **Core Triad:**
  1. **URU Engine:** Safe-Rust engine, C99 FFI (`uru_api.h`), Windows Fluent GUI + expanding Linux (Slint/Wayland) and macOS (Slint/Cocoa) desktop GUIs, driverless VFS mounting.
  2. **`.ZUR` Container Format (`v0.8.3-beta.1`):** FastCDC chunking, two-tier BLAKE3 Merkle trees, Cauchy $\text{GF}(2^8)$ Reed-Solomon bitrot self-healing (`RS-FEC`), post-quantum ML-KEM-1024 cryptographic sealing, and WAF=1.00 zero-spooling flash preservation.
  3. **`DungBeetle26` (`v0.7.1`):** Canonical empirical benchmark corpus (Tier 1 Basic 982.9 MB, Tier 2 Standard 8.86 GB, Tier 3 Extended ~50 GB upcoming).
* **Collectible Hardware Side-Project:** A support-free, 24-part, 450 mm 3D-printable scale model of the traditional Beypore *Uru* sailing vessel (`/3d-model`), with STL files packaged in `URU_STL_files_v0.72.zur` on GitHub Releases to encourage real-world usage of URU.

#### B. BORNEO (`borneo.sumatrasys.com`) — *Scaffold Ready for Phase 2*
* **Domain:** High-throughput audio, video, and spatial media processing.
* **Core Technology:** C++20, SIMD vectorization, Vulkan compute shaders.
* **Key Offerings:** Automated codec pipelines, spectral audio DSP, hardware-accelerated transcoding (AV1, ProRes).

#### C. BONAIRE (`bonaire.sumatrasys.com`) — *Scaffold Ready for Phase 2*
* **Domain:** Modern, reproducible, minimal Linux OS distribution.
* **Distribution Strategy:** Minimal base/netinstaller ISO (<1.8 GB) on GitHub Releases + decentralized BitTorrent (`.torrent` / magnet links) + optional Cloudflare R2 object storage for full images.

---

## 3. Research, Publishing & Strategic Industry Expansion

* **Theoretical & Hardware Research (`/research`):**
  * Balanced Ternary Logic (`-1, 0, +1`), Nonary memory compaction, hardware-software co-design, and futuristic modular architecture principles.
* **Scientific Publishing & Books (`/publications`):**
  * Flagship monograph *The Silicon Nervous System: Foundations for Autonomous & Resilient Computing*, plus peer-reviewed papers (JOSS, USENIX FAST triage, IEEE DCC bitshuffle/ML-KEM).
* **Applied Industry Vectors (`/ecosystem` & `/research`):**
  * Expanding Sumatra Singularity deterministic state engines into Biotechnology & Genomics pipelines, Precision Agriculture telemetry, Logistics & Supply Chain, Next-Gen ERPs, and Hardware Architecture Design.
* **7 URU Core R&D Frontiers (`uru.sumatrasys.com/rnd`):**
  1. Near-Duplicate and Version-Aware Archival Compression
  2. Safe Reversible Recompression for Already-Compressed Data (PRONOM-guided)
  3. Tensor, Model, and Numerical Data Compression (`FP32`/`FP16`/`BF16`, LoRA deltas)
  4. Verifiable Storage and Provable Retrievability (BLAKE3 Merkle + RS-FEC)
  5. Federated, Content-Addressed, and Durable Sharing Fabrics (QUIC)
  6. Adaptive, Workload-Aware, and Hybrid Compression Strategies (entropy classifiers + thermal governor)
  7. Compression-for-Access: Querying Without Unpacking (tail-indexed `.ZUR` range reads)
