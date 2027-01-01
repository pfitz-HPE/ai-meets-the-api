# Lessons learned: ClearPass

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### Build on the REST API, not the legacy API
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** examples online mix the REST API with the older XML API.
- **Cause:** the legacy API stopped getting new functions after ClearPass 6.6; new development is on REST.
- **Fix:** use REST; only use the legacy API for a function REST doesn't have yet.
- **Source or proof:** https://developer.arubanetworks.com/cppm/docs/introduction
