# Lessons learned: Aruba Central

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### The guide and the SDK disagree on parameter names
- **Date added:** 2027-01-01
- **Last verified:** 2026-12-20
- **Symptom:** the local profiles guide shows `object_type`, `scope_id` and `persona`; PyCentral uses `object-type`, `scope-id`, `device-function` and `view-type`.
- **Cause:** the SDK moved to the names the API reference documents; the guide hadn't caught up.
- **Fix:** start with the hyphenated names, prove them with one harmless call, and record the result.
- **Source or proof:** developer hub local profiles guide; PyCentral release notes.

### Sites want full country names
- **Date added:** 2027-01-01
- **Last verified:** 2026-12-09
- **Symptom:** site creation fails with a 400 when the country is `US`.
- **Cause:** the API expects the full name, such as `United States`.
- **Fix:** send full country and state names.
- **Source or proof:** lab call.

### A value set on a device group beats the site
- **Date added:** 2027-01-01
- **Last verified:** 2026-11-22
- **Symptom:** a per-site value is ignored on some devices.
- **Cause:** device group scope takes precedence over site scope.
- **Fix:** don't set a value on a device group if it varies by site.
- **Source or proof:** configuration model page (see `platforms/aruba-central.md`).
