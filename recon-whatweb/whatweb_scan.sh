#!/bin/bash
# whatweb_scan.sh — Technology/CMS fingerprinting against DVWA
# Usage: ./whatweb_scan.sh http://localhost

set -e
TARGET="${1:-http://localhost}"
OUTDIR="$(dirname "$0")/results"
mkdir -p "$OUTDIR"

echo "[*] Running WhatWeb against $TARGET"
whatweb -v "$TARGET" --log-verbose="$OUTDIR/whatweb_report.txt"

echo "[*] Scan complete. Results saved to $OUTDIR/whatweb_report.txt"
echo "[*] Look for: PHP version, web server, exposed frameworks/libraries with known CVEs"
