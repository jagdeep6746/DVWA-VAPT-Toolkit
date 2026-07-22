# Unrestricted File Upload — DVWA

Target: `DVWA → File Upload` module

## Methodology

The module lets you upload a file, intended for images only. The test is
whether the server (a) accepts a script file at all, and (b) whether that
uploaded file is then reachable and **executable** via a direct URL.

## Manual testing (do this first, by hand)

1. Create a small test PHP file locally — **keep it non-destructive**, its
   only job is to prove code execution occurred:

   ```php
   <?php echo "upload-poc-" . md5("dvwa-test"); ?>
   ```

2. Save it as `poc.php` and upload it via the DVWA File Upload form
3. Note the path the app reports (usually `/hackable/uploads/poc.php`)
4. Browse directly to that path — if you see the md5 hash string printed,
   the server executed your uploaded PHP file. That confirms unrestricted
   upload → remote code execution.

**Why this PoC and not a webshell:** the goal is to *prove* the
vulnerability class exists — that the server will execute arbitrary
uploaded code — not to build a persistent access tool. A single `echo`
statement proves execution just as conclusively as a full backdoor would,
without leaving anything exploitable behind if you forget to clean up.

## Testing across levels

| Level | Expected result |
|---|---|
| Low | No validation — `.php` uploads directly and executes |
| Medium | Checks MIME type/extension via a blacklist — try renaming to `.phtml`, `.php5`, or manipulating the `Content-Type` header in the upload request |
| High | Often checks the file's actual image header (magic bytes) — a common bypass technique is appending PHP code after a valid image's binary header (polyglot file); documenting *that* this is theoretically possible is enough for a portfolio writeup without needing to construct one |
| Impossible | Re-encodes the image server-side (strips anything non-image) and randomizes the filename — should fully resist |

## Finding writeup format

```
Finding: Unrestricted file upload leading to remote code execution (File Upload module, Low security)
Severity: Critical
Evidence: Uploaded poc.php was accepted with no extension/content validation and executed
          server-side when accessed directly, printing the expected PoC string
Remediation: Validate file type via content inspection (not just extension), store uploads
             outside the web root, disable script execution in the upload directory,
             randomize stored filenames (see Impossible level source)
```

## Clean-up

Remember to delete any test files you upload (`hackable/uploads/`) once
you're done documenting the finding.
