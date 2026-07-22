# WhatWeb Scan

Fingerprints the technology stack (server, CMS, JS libraries, PHP version).

## Prerequisites

```bash
sudo apt install whatweb    # Debian/Ubuntu (Kali has it pre-installed)
```

## Usage

```bash
chmod +x whatweb_scan.sh
./whatweb_scan.sh http://localhost
```

Output saved to `results/whatweb_report.txt`.

## What to look for

- **PHP version** — DVWA typically runs an older PHP version deliberately;
  note it and cross-reference for known CVEs
- **Web server + version** — same idea
- **Any JS library versions detected** — check for known XSS/prototype
  pollution CVEs in outdated libraries

This feeds directly into your report's "Technology Stack" section —
pair each identified component/version with any relevant known CVEs.
