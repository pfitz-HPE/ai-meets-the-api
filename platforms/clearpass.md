# ClearPass jump start

ClearPass Policy Manager REST API. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| The server's own API explorer | On the ClearPass server | Exact endpoints for that server's version |
| ClearPass API introduction | https://developer.arubanetworks.com/cppm/docs/introduction | REST API vs the legacy API |
| Getting started | https://developer.arubanetworks.com/cppm/docs/getting-started-with-the-clearpass-policy-manager-api | API clients, tokens, privileges |
| Python SDK (`pyclearpass`) | https://github.com/aruba/pyclearpass | How calls are made in Python |
| SDK getting started | https://developer.arubanetworks.com/cppm/docs/getting-started-with-pyclearpass | Install and first script |

If sources disagree, the server's own API explorer wins.

## Access (used by Start Here, stage 4)

1. **Lab server:** confirm one the user may use. Never production.
2. **API client:** create one with an operator profile limited to what's needed, following the current guide. Store the client ID and secret in a file ignored by Git.
3. **Check:** a read-only call, such as listing endpoints, returns 200.

## Grounding

- Use the REST API. Only fall back to the legacy API for something REST doesn't cover, and say so.
- Before writing code, find each endpoint in the server's API explorer and cite it.

## Orientation: questions to look up, not answers to trust

- Which grant type fits: client credentials or password?
- How long do access tokens last, and where is that set?
- Which operator profile gives the least privilege for the task?
- Where do API calls show up in the audit log?

## Prove it in the lab

- What does a policy change through the API look like in the audit log?

Record results in `lessons-learned/clearpass.md`.
