#!/bin/bash
# nikto_scan.sh — Web server misconfiguration scan against DVWA
# Usage: ./nikto_scan.sh http://localhost

set -e
TARGET="${1:-http://localhost}"
OUTDIR="$(dirname "$0")/results"
mkdir -p "$OUTDIR"

echo "[*] Running Nikto against $TARGET"
nikto -h "$TARGET" -output "$OUTDIR/nikto_report.txt" -Format txt

echo "[*] Scan complete. Results saved to $OUTDIR/nikto_report.txt"
echo "[*] Look for: outdated software banners, missing security headers, default files/directories exposed"
