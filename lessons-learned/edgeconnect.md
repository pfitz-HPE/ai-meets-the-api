# Lessons learned: Aruba EdgeConnect SD-WAN

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### Orchestrator 9.3 changed every endpoint definition
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** scripts written for earlier Orchestrator releases fail after an upgrade.
- **Cause:** in release 9.3 the REST endpoint definitions changed and aren't backward compatible.
- **Fix:** review every call against the new definitions before upgrading, using the 9.3 endpoint table on the developer hub.
- **Source or proof:** https://developer.arubanetworks.com/aruba-edgeconnect
