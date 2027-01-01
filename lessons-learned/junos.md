# Lessons learned: Junos devices

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### The REST API is off until you configure it
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** REST calls to a device get no answer.
- **Cause:** the REST service has to be configured on the device first.
- **Fix:** configure it at `[edit system services rest]`, with HTTPS, following the current guide.
- **Source or proof:** https://www.juniper.net/documentation/us/en/software/junos/rest-api/topics/task/rest-api-configuring.html
