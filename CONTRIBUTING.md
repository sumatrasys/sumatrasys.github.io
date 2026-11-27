# Contributing to Sumatra Singularity & ZUR-URU

Thank you for your interest in contributing to Sumatra Singularity projects.

## Ways to Contribute
- **Bug Reports** — Open a GitHub Issue with reproduction steps, OS/architecture, and URU version.
- **Feature Proposals & Architecture** — Start a thread in GitHub Discussions.
- **Desktop GUI Ports (Linux & macOS)** — Help extend native desktop shells around the Rust/C99 core engine.
- **Empirical Benchmarking** — Run DungBeetle26 tiers on your storage hardware and share verifiable logs.
- **Documentation & Spec Review** — Clarify `.zur` container specifications, CLI guides, and build docs.
- **3D Ship Collectible** — Share print profiles, build notes, or finished rig photos in GitHub Discussions.

## Code Style & Commit Conventions
- **Rust:** Format with `cargo fmt` (`rustfmt`) and check with `cargo clippy`.
- **C99:** Format with `clang-format` according to repository configuration.
- **Web Monorepo (`apps/*`, `packages/*`):** Astro v5 + Tailwind CSS v4 (`npm run build` must succeed cleanly before committing).
- **Commits:** Use clear, descriptive commit messages (Conventional Commits style such as `feat:`, `fix:`, `docs:`, `chore:`).

## Constraints
- **Zero Telemetry:** Never introduce tracking scripts, analytics pixels, or hidden phone-home endpoints.
- **No Dummy Contacts:** All project communication routes through GitHub.

## Communication Channels
- Organization: https://github.com/sumatrasys
- ZUR-URU Issues: https://github.com/sumatrasys/ZUR-URU/issues
- ZUR-URU Discussions: https://github.com/sumatrasys/ZUR-URU/discussions
- Private Security Advisories: https://github.com/sumatrasys/ZUR-URU/security/advisories/new
