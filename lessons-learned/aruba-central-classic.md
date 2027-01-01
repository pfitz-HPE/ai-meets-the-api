# Lessons learned: Classic Aruba Central

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### The base URL depends on the account's cluster
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** valid credentials get rejected.
- **Cause:** each Classic Central account lives in one geographic cluster with its own API base URL.
- **Fix:** look up the account's cluster and use that cluster's base URL from the reference guide.
- **Source or proof:** https://developer.arubanetworks.com/central/docs/api-reference-guide
