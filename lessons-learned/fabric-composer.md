# Lessons learned: Fabric Composer

Living document. Treat entries as hints, not facts: re-check anything older than six months. Entry format: see `_template.md`.

### Tokens expire quickly by default
- **Date added:** 2027-01-01
- **Last verified:** 2027-01-01
- **Symptom:** a long script starts failing with authorization errors partway through.
- **Cause:** the API token's lifetime defaults to 30 minutes.
- **Fix:** request a new token when one expires, or set the lifetime to suit the job.
- **Source or proof:** https://developer.arubanetworks.com/aruba-fabric-composer/docs/getting-started-with-the-afc-api
