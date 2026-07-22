# Nikto Scan

Web server configuration and known-file scanner.

## Prerequisites

```bash
sudo apt install nikto    # Debian/Ubuntu
brew install nikto        # macOS
```

## Usage

```bash
chmod +x nikto_scan.sh
./nikto_scan.sh http://localhost
```

Output saved to `results/nikto_report.txt`.

## What to look for

- Missing security headers (X-Frame-Options, X-Content-Type-Options, etc.)
- Outdated server software banners
- Exposed default files (e.g. `/phpinfo.php`, backup files, `.git` folders)
- Directory listing enabled

## Note on DVWA specifically

DVWA is *supposed* to look bad in a Nikto scan — that's the point. Compare
what Nikto flags here against what you'd expect on a properly hardened
production server, and note it in your writeup as "expected for a
training target" vs. genuinely actionable findings.
