# Cross-Site Scripting (XSS) — DVWA

Target: `DVWA → XSS (Reflected)` and `XSS (Stored)` modules

## Methodology

Reflected XSS: input is echoed back in the immediate response without
encoding. Stored XSS: input is saved server-side and served to other
users later (e.g. a guestbook).

## Manual testing (do this first, by hand)

**Reflected** — in the "What's your name?" field:
```
<script>alert('xss-poc')</script>
```
If an alert box pops up, the input isn't being HTML-encoded before render.

**Stored** — in the guestbook message field, same payload. Then reload the
page (or view it as a different session) to confirm it persists and
fires for other viewers too — that's what makes stored XSS more severe
than reflected (it doesn't require tricking a victim into clicking a
crafted link).

## Automated PoC

`xss_test.py` sends a payload with a unique marker and checks whether it
comes back **unescaped** in the response (i.e. `<script>` intact, not
converted to `&lt;script&gt;`) — proves the vulnerability without
depending on a real browser to execute anything.

### Usage

```bash
python xss_test.py --url http://localhost --cookie "PHPSESSID=<your_session_id>; security=low"
```

## Testing across levels

| Level | Expected result |
|---|---|
| Low | Payload reflects/stores unescaped |
| Medium | Often blocks the literal string `<script>` — try alternate tags/casing: `<ScRiPt>`, `<img src=x onerror=...>` |
| High | Uses regex to strip `<script>` more thoroughly — try event-handler-based payloads or encoding tricks |
| Impossible | Uses `htmlspecialchars()` — should defeat all of the above; confirm your payload comes back fully HTML-entity-encoded |

## Finding writeup format

```
Finding: Reflected XSS in "name" parameter (XSS Reflected module, Low security)
Severity: Medium-High
Evidence: Payload <script>alert('xss-poc')</script> executed in browser;
          confirmed via automated check that input is reflected without HTML encoding
Remediation: HTML-encode all user input before rendering (see Impossible level's htmlspecialchars() usage)
```
