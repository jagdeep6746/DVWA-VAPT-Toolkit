# DVWA Setup

## Quickest option — Docker

```bash
docker run --rm -it -p 80:80 vulnerables/web-dvwa
```

Then browse to `http://localhost` (or `http://127.0.0.1`).

## First-time setup

1. Go to `http://localhost/setup.php`
2. Click **"Create / Reset Database"**
3. Log in with the default credentials:
   - Username: `admin`
   - Password: `password`

## Confirm it's running

```bash
curl -I http://localhost/login.php
```

Expect a `200 OK` (or a redirect to `login.php`).

## Set the security level

Once logged in, go to **DVWA Security** in the left nav and pick a level
(Low / Medium / High / Impossible). See `../Security_Level/README.md` for
what each one changes. **Start every test at Low.**

## Session cookie (needed by the test scripts in this project)

DVWA test scripts need your authenticated session cookie and CSRF token
(if applicable at the level you're testing). Get your `PHPSESSID` cookie
value from your browser's dev tools (Application/Storage tab → Cookies)
after logging in, and pass it to the scripts as shown in each folder's
README.

## Stopping DVWA

`Ctrl+C` in the terminal running the container (the `--rm` flag means it
cleans up automatically).
