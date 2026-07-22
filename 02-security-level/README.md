# DVWA Security Levels

DVWA has four security settings that change how much input filtering/output
encoding is applied. Testing the same vulnerability at each level is the
core learning exercise — it shows you what actually stops an attack vs.
what's just security theater.

| Level | What it does |
|---|---|
| **Low** | No input sanitization. Every vulnerability is exploitable directly — this is your baseline. |
| **Medium** | Partial filtering (e.g. blacklists specific keywords like `script` or `SELECT`, addslashes() on some inputs). Usually bypassable with alternate syntax/encoding. |
| **High** | Stronger filtering (whitelisting, prepared statements in some modules, stricter regex). Some vulnerability classes become very hard or impossible without a specific bypass technique. |
| **Impossible** | Proper secure coding: parameterized queries, output encoding, strict validation, CSRF tokens, MFA-style checks. This is the "correct" reference implementation — compare your findings against its source code to understand *why* your attack failed. |

## Recommended testing flow

1. Test at **Low** — confirm the vulnerability exists and understand the raw attack
2. Test at **Medium** — see what filter is in place, then find a bypass (e.g. case variation for a blacklist, encoding for a WAF-style filter)
3. Test at **High** — see if you can still break it, and if not, why not
4. Read the **Impossible** source code (in the DVWA container at
   `/var/www/html/vulnerabilities/<name>/source/impossible.php`) to see the
   actual fix

## Changing the level

DVWA UI → **DVWA Security** (left nav) → select level → **Submit**.
This is stored server-side against your session, so re-select it if you
log out and back in.
