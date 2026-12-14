# Security Policy — Sumatra Singularity & ZUR-URU

## Supported Versions

| Component | Version | Security Support |
| --- | --- | --- |
| URU Suite (`ZUR-URU`) | `v0.4.x-beta` | Active |
| ZUR Container Format | `v0.8.x-beta` | Active |
| Older snapshots | `< v0.4.0` | Unsupported |

## Reporting a Vulnerability

**Please do NOT open a public GitHub Issue for undisclosed security or cryptographic vulnerabilities.**

Submit vulnerability reports privately via GitHub Private Vulnerability Reporting:
- https://github.com/sumatrasys/ZUR-URU/security/advisories/new
- Organization portal: https://github.com/sumatrasys

For sensitive reports, encrypt details using our Release Signer PGP public key published at:
- https://sumatrasys.com/security/
- https://uru.sumatrasys.com/downloads/#verification

Key Fingerprint:
`3F9A 8B21 0E7C 42A1 D90E 5F33 A410 CE88 9D77 B104`

## Cryptographic Attestation
Official release binaries include SHA-256 digests, Sigstore Cosign signatures, and PGP master key signatures. Always verify artifacts before installation.
