# 05. Roadmap & Next Steps for Future Sessions

If this session ends or you are picking up work in a new session, follow this step-by-step roadmap:

---

## 1. Immediate Next Steps (Parent Portal Finalization)

### A. Wire Up Real Contact Form Token
* Currently, `apps/parent/src/pages/contact.astro` has a placeholder:
  ```html
  <input type="hidden" name="access_key" value="YOUR_WEB3FORMS_ACCESS_KEY" />
  ```
* Go to [Web3Forms](https://web3forms.com), enter your destination email (e.g., `contact@sumatrasys.com` or private address), copy the free Access Key, and replace the placeholder in `contact.astro`.
* This ensures contact submissions reach your inbox without exposing your email address in client-side HTML or GitHub commits.

### B. Remote GitHub Repository Link
* The repository is currently committed locally. Push to your GitHub organization:
  ```bash
  git remote add origin https://github.com/sumatrasingularity/sumatra-web.git
  git push -u origin main
  ```
* Ensure GitHub Pages is set to use **GitHub Actions** in the repository settings.

---

## 2. Phase 2 Roadmap: Expanding the Subdomains

When you are ready to expand beyond the current scaffolding:

### Track 1: URU Subdomain (`apps/uru`)
1. **Interactive In-Browser WASM Inspector:**
   * Build a lightweight client-side demo using WebAssembly where users can drag and drop a file to view its magic-byte headers and integrity checksums locally in their browser.
2. **Frictionless Pre-Download Survey Modal:**
   * Implement the 3-question survey modal (Usage context, primary role, first-time downloader) prior to triggering GitHub Releases binary download.
3. **Starlight Documentation:**
   * Mount Astro Starlight to document the `.ur` format specification and CLI usage.

### Track 2: BORNEO Subdomain (`apps/borneo`)
1. **Interactive CLI Command Builder:**
   * A visual configurator where visitors select input format, output codec (AV1, ProRes), bitrate, and filters to generate a copyable `borneo` CLI command string.
2. **Spectral DSP Benchmarks:**
   * Visual charts showcasing hardware-accelerated transcoding speedup.

### Track 3: BONAIRE Subdomain (`apps/bonaire`)
1. **ISO Download & Distribution Matrix:**
   * Minimal base ISO download link (<1.8 GB) hosted on GitHub Releases.
   * Full desktop ISO magnet links and `.torrent` file generation.
   * Prominent copy-to-clipboard SHA-256 verification command.
2. **System Requirements & Installation Guide:**
   * Hardware requirement cards (Minimum vs. Recommended RAM, CPU, GPU).
   * Live USB creation instructions using `dd`, Ventoy, and Rufus.

---

## 3. Important Architectural Constraints to Keep in Mind
* **Zero Telemetry Guarantee:** Never inject third-party tracker scripts (no Google Tag Manager, Meta Pixels, or cookies). Use Cloudflare Web Analytics (cookie-free) if traffic telemetry is needed.
* **GitHub Releases Limit:** Remember the 2 GB per file cap when uploading release binaries or ISO images.
* **Keep CNAME Intact:** Every sub-app has its own `public/CNAME` file so Astro builds never wipe domain routing.
