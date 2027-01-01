# Lessons learned: Apstra

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### Match the SDK to the server release
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** SDK calls fail or behave differently than the docs say.
- **Cause:** from Apstra 6.0, the SDK version matches the Apstra version.
- **Fix:** install the SDK that matches the server release, and read that release's docs.
- **Source or proof:** https://www.juniper.net/documentation/us/en/software/apstra6.1/apstra-user-guide/topics/task/aos-sdk.html

### The public Python library is for learning
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** the community Python library doesn't cover what you need.
- **Cause:** its own docs say it isn't production-ready and doesn't cover the whole API.
- **Fix:** use it for examples; call the REST API directly for anything it lacks.
- **Source or proof:** https://apstra-api-python.readthedocs.io
