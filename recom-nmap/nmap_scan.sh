#!/bin/bash
# nmap_scan.sh — Recon scan of the DVWA target
# Usage: ./nmap_scan.sh <target-ip-or-host>

set -e
TARGET="${1:-localhost}"
OUTDIR="$(dirname "$0")/results"
mkdir -p "$OUTDIR"

echo "[*] Running nmap service/version scan against $TARGET"
nmap -sV -sC -T4 -oN "$OUTDIR/nmap_${TARGET//[:\/]/_}.txt" "$TARGET"

echo "[*] Scan complete. Results saved to $OUTDIR/nmap_${TARGET//[:\/]/_}.txt"
echo "[*] Look for: open port 80/443 (web), unexpected extra ports, service versions with known CVEs"
