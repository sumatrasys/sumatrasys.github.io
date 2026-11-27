#!/usr/bin/env sh
# URU Installer — Sumatra Singularity
# https://uru.sumatrasys.com
#
# The automated one-line installer for URU is currently in preparation.
# Please download the appropriate signed beta package from GitHub Releases:
#
#   https://github.com/sumatrasys/ZUR-URU/releases
#
# Supported platforms:
#   Windows  — InnoSetup installer (.exe) or standalone CLI
#   Linux    — AppImage, .deb package, or static binary
#   macOS    — .app bundle (.tar.gz) for x86_64 and Apple Silicon

set -e

echo ""
echo "================================================================"
echo "           URU — Sumatra Singularity Archiving Suite            "
echo "                 Automated Installer (Preview)                  "
echo "================================================================"
echo ""
echo "  Notice: The automated curl | sh installer is not yet live."
echo ""
echo "  Please download the signed release package for your platform:"
echo ""
echo "     https://github.com/sumatrasys/ZUR-URU/releases"
echo "     https://uru.sumatrasys.com/downloads"
echo ""
echo "  Available Public Beta Packages (v0.4.2-beta1):"
echo "     * Windows x64 / ARM64  -- InnoSetup Installer (.exe)"
echo "     * Linux x86_64         -- .AppImage / .deb"
echo "     * macOS x86_64 / arm64 -- .app Bundle (.tar.gz)"
echo ""
echo "  Always verify signatures via SHA-256, Sigstore Cosign, or PGP:"
echo "     https://uru.sumatrasys.com/downloads#verification"
echo ""
exit 0
