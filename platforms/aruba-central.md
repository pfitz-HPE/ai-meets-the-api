# Aruba Central jump start

Covers **new** HPE Aruba Networking Central. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| Developer hub index for AI | https://developer.arubanetworks.com/new-central/llms.txt | **Start here.** Index of every guide and reference page |
| Getting started | https://developer.arubanetworks.com/new-central/docs/getting-started-with-rest-apis | Base URLs, rate limits, status codes |
| Tokens | https://developer.arubanetworks.com/new-central/docs/generating-and-managing-access-tokens | Credentials and token lifetimes |
| Configuration reference | https://developer.arubanetworks.com/new-central-config/reference | Endpoints and bodies |
| Configuration model | https://arubanetworking.hpe.com/techdocs/VSG/docs/002-central/central-020-config-model/ | How profiles, scopes and precedence work. Read before designing |
| Python SDK (`pycentral`) | https://github.com/aruba/pycentral | How calls are made in Python. Read the release notes |
| What changed | https://github.com/aruba/pycentral/releases and the developer hub | Diff since your last session |
| Central MCP server | https://developer.arubanetworks.com/new-central/docs/central-mcp-server | Asking questions of a live workspace without code |

Tip: add `.md` to a developer hub guide URL for a clean Markdown version.

If sources disagree, the reference and a lab test win.

## Access (used by Start Here, stage 5)

Look up each step in the Tokens guide; screens change.
1. **Lab workspace:** confirm the user has a GreenLake workspace with new Central. Never a customer's.
2. **API client:** create a personal API client for the Central instance. Copy the secret when it's shown.
3. **Base URL:** find it in Central, as the getting-started guide describes.
4. **Store it:** copy `templates/central_token.example.yaml` to `central_token.yaml` and fill it in. It's ignored by Git.
5. **Check:** run `scripts/hello_central.py`. It must print `PASS`.

## Grounding

- **New or Classic?** Training data mixes Classic Central and new Central. They use different hosts, credentials and endpoints. Confirm which one every example targets. If the account is on Classic Central, switch to `aruba-central-classic.md`.
- Before writing code, find each endpoint in the current reference and cite it.
- Check each endpoint's version label; some are still alpha.
- List what the sources don't answer. Don't fill gaps with guesses.

## Orientation: questions to look up, not answers to trust

- What's the rate limit, and is it per client or per account?
- How long do tokens last, and how are they renewed?
- What's the difference between a library profile and a local profile?
- Which scopes exist, and which one wins when two set the same value?
- How does an assignment tie a profile, a scope and a device function together?
- What does a site need at creation (address format, timezone format)?
- For MSPs: how does one credential reach a tenant?

## Prove it in the lab

- What does creating the same local override twice return, and which method updates it?
- When you override one field of a WLAN at a site, what happens to the fields you left out?
- Can you write to the same scope in parallel, or must writes go one at a time?
- Does reading an object that doesn't exist return an error or a 200?

Record results in `lessons-learned/aruba-central.md`.
