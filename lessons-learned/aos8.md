# Lessons learned: AOS 8

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### The API isn't on port 443
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** API calls to the Conductor time out or are refused.
- **Cause:** by default the REST API runs on port 4343 on the Conductor and managed devices.
- **Fix:** use port 4343 unless the user's setup says otherwise; check firewalls in between.
- **Source or proof:** https://developer.arubanetworks.com/aruba-aos/docs/getting-started-aos8-restapi
