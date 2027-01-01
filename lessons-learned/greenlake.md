# Lessons learned: HPE GreenLake platform

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### A platform API client isn't a Central API client
- **Date added:** 2027-01-01
- **Last verified:** 2026-12-06
- **Symptom:** a 401 when using a GreenLake platform client against Central.
- **Cause:** API clients are created for a specific service.
- **Fix:** create the client for the service you're calling.
- **Source or proof:** lab call.

### Tenant creation needs contact details
- **Date added:** 2027-01-01
- **Last verified:** 2026-12-08
- **Symptom:** creating an MSP tenant returns a 500.
- **Cause:** the request was missing the address, phone and email.
- **Fix:** send the full body from the developer portal's MSP onboarding guide.
- **Source or proof:** lab call.
