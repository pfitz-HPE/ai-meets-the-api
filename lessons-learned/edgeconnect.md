# Lessons learned: Aruba EdgeConnect SD-WAN

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### Orchestrator 9.3 changed most endpoint definitions
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** scripts written for Orchestrator releases before 9.3 fail after an upgrade.
- **Cause:** in 9.3.0 most endpoints changed to support role-based access control on the API. From 9.3.1, a legacy API support setting keeps a list of frequently used older endpoints working.
- **Fix:** write new code against the current endpoints. For old scripts, check the endpoint mapping table and whether legacy support covers the calls you use.
- **Source or proof:** https://developer.arubanetworks.com/edgeconnect/docs/pre-93-orchestrator-api-end-points and https://developer.arubanetworks.com/edgeconnect/docs/rest-api-table-for-93
