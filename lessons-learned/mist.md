# Lessons learned: Mist

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### Cloning an org doesn't carry WLAN template scope
- **Date added:** 2027-01-01
- **Last verified:** 2026-12-11
- **Symptom:** after cloning, WLAN templates exist in the new org but no SSIDs broadcast.
- **Cause:** a clone copies templates but not sites or site groups, so templates scoped to them apply to nothing.
- **Fix:** after the clone, recreate site groups, then set each WLAN template's scope again by matching names.
- **Source or proof:** lab clone of a test org, compared template scope before and after.

### Wrong cloud looks like a bad token
- **Date added:** 2027-01-01
- **Last verified:** 2026-12-20
- **Symptom:** 401 with a token you know is valid.
- **Cause:** the API host doesn't match the org's regional cloud.
- **Fix:** check the host against the org's cloud before replacing the token.
- **Source or proof:** Mist automation guide (see `platforms/mist.md`).

### Send site variable values as strings
- **Date added:** 2027-01-01
- **Last verified:** 2026-12-13
- **Symptom:** a VLAN value comes through from a spreadsheet as `100.0`.
- **Cause:** spreadsheets store numbers as floats.
- **Fix:** convert and validate every value before the first call; send variables as strings.
- **Source or proof:** lab run; site variables read back as strings.
