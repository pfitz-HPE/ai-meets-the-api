# Lessons learned: Aruba CX switches

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### Newer firmware needs a CSRF token as well as the session cookie
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** a script that worked on older switches fails after login on newer firmware.
- **Cause:** from firmware 10.09, a CSRF token is required in addition to the session cookie.
- **Fix:** capture and send the token after login; check the guide for your firmware version.
- **Source or proof:** https://developer.arubanetworks.com/aoscx/docs/introduction
