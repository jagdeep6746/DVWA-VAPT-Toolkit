# SQL Injection — DVWA

Target: `DVWA → SQL Injection` module (`vulnerabilities/sqli/`)

## Methodology

1. Log in, set security level (start at **Low**)
2. The page takes a `id` parameter and returns a First/Surname name pair
3. Test whether the raw input reaches the SQL query unsanitized

## Manual testing (do this first, by hand, in the browser)

In the "User ID" field, try:

```
1' OR '1'='1
```

If the app returns **every** user instead of just one, the input isn't
being parameterized — classic SQL injection.

## Automated PoC

`sqli_test.py` automates the same test plus a UNION-based extraction PoC
that pulls DVWA's own dummy `users` table (username + password hash) —
this is the standard way to *prove* SQLi allows unauthorized data access,
using DVWA's built-in seed data rather than anything sensitive.

### Usage

```bash
pip install requests
python sqli_test.py --url http://localhost --cookie "PHPSESSID=<your_session_id>; security=low"
```

Get your `PHPSESSID` from browser dev tools after logging into DVWA.

## Testing across levels

| Level | Expected result |
|---|---|
| Low | Both payloads succeed directly |
| Medium | Often uses `mysqli_real_escape_string` — try the same payloads via a POST-based numeric field or bypass the quote requirement entirely (numeric injection often still works: `1 OR 1=1`) |
| High | Usually restricts input length/format via regex — document what the filter allows and whether any bypass exists |
| Impossible | Should fully resist — read the source to see the parameterized query fix |

## Finding writeup format

```
Finding: SQL Injection in id parameter (SQLi module, Low security)
Severity: Critical
Evidence: Payload "1' OR '1'='1" returned all user records instead of one;
          UNION-based query extracted username/password hashes from users table
Remediation: Use parameterized queries / prepared statements (see Impossible level source)
```
