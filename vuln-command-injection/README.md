# OS Command Injection — DVWA

Target: `DVWA → Command Injection` module (`vulnerabilities/exec/`)

## Methodology

The module takes an IP address and runs a `ping` command against it
server-side. If the app concatenates your input directly into a shell
command, you can append additional commands.

## Manual testing (do this first, by hand)

In the IP field:
```
127.0.0.1 && whoami
```
or
```
127.0.0.1; whoami
```

If the output includes a username (e.g. `www-data`) alongside the ping
results, the input is reaching a shell unsanitized.

## Automated PoC

`cmdi_test.py` sends a benign, read-only command (`whoami`, `id`) chained
onto the expected input and checks whether the output appears — this
proves command execution without running anything destructive.

### Usage

```bash
python cmdi_test.py --url http://localhost --cookie "PHPSESSID=<your_session_id>; security=low"
```

## Testing across levels

| Level | Expected result |
|---|---|
| Low | Direct chaining (`&&`, `;`, `\|`) works |
| Medium | Usually blacklists `&&` and `;` — try a single `\|` or newline-based chaining |
| High | Blacklists more separators and may only allow a whitelist of IP-like characters — look for encoding or unusual separator bypasses |
| Impossible | Uses `escapeshellarg()` and input validation — should fully resist |

## Finding writeup format

```
Finding: OS Command Injection in IP field (Command Injection module, Low security)
Severity: Critical
Evidence: Payload "127.0.0.1 && whoami" returned the web server's process user in the response
Remediation: Never build shell commands from user input; if unavoidable, use escapeshellarg()
             and a strict input whitelist (see Impossible level source)
```
