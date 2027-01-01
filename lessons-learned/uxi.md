# Lessons learned: UXI

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### Inventory and subscriptions aren't in the UXI API
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** no UXI endpoint adds a sensor to inventory or assigns a subscription.
- **Cause:** those steps happen in HPE GreenLake, not in UXI.
- **Fix:** use the GreenLake API for inventory and subscriptions, then the UXI API for groups and tests.
- **Source or proof:** https://developer.arubanetworks.com/uxi/docs/onboarding-api
