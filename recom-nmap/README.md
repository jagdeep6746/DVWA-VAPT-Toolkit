# Nmap Scan

Basic service/version discovery against the DVWA host.

## Prerequisites

```bash
sudo apt install nmap    # Debian/Ubuntu
brew install nmap        # macOS
```

## Usage

```bash
chmod +x nmap_scan.sh
./nmap_scan.sh localhost
```

Output is saved to `results/nmap_<target>.txt`.

## What to look for

- **Open ports**: DVWA should just be showing 80 (or 443). Anything else
  unexpected on the host is worth investigating separately.
- **Service versions**: cross-reference against known CVEs for that exact
  version (e.g. an outdated Apache/PHP version).
- **-sC default scripts**: nmap's default script set will flag some common
  misconfigurations automatically (e.g. weak HTTP methods enabled).

## Example finding writeup format

```
Finding: Apache 2.4.x running with default HTTP TRACE method enabled
Severity: Low
Evidence: nmap output showing "TRACE" in Allow header
Remediation: Disable TRACE method in Apache config (TraceEnable Off)
```
