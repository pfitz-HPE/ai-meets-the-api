# Aruba EdgeConnect SD-WAN jump start

Orchestrator and appliance APIs. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| Orchestrator's own API docs (Swagger) | In Orchestrator: Support > REST APIs | Exact endpoints for that Orchestrator's release |
| EdgeConnect developer guides | https://developer.arubanetworks.com/edgeconnect/docs/intro | Integration points, authentication, examples |
| Making API requests | https://developer.arubanetworks.com/edgeconnect/docs/making-api-requests | API keys and base URLs |
| Where the endpoints are defined | https://developer.arubanetworks.com/edgeconnect/docs/aruba-orchestrator-and-edgeconnect-api-endpoints | Finding the Swagger definitions |
| Python SDK (`pyedgeconnect`) | https://github.com/aruba/pyedgeconnect | How calls are made in Python |
| SDK docs | https://pyedgeconnect.readthedocs.io/en/latest/ | Module reference |

If sources disagree, the Orchestrator's own Swagger wins.

## Access (used by Start Here, stage 5)

1. **Lab Orchestrator:** confirm one the user may use. Never production.
2. **API key:** create one in Orchestrator with the least privilege that works, following the current guide. Store it in a file ignored by Git.
3. **Check:** a read-only call, such as listing appliances, returns 200.

## Grounding

- Confirm the Orchestrator release first. Endpoint definitions changed between releases.
- Before writing code, find each endpoint in that Orchestrator's Swagger and cite it.
- Decide whether a task belongs at Orchestrator level or appliance level.

## Orientation: questions to look up, not answers to trust

- How does API key authentication work, and when is a CSRF token needed?
- Which changes should go through Orchestrator templates instead of direct API calls?
- How do you collect statistics without polling too often?

## Prove it in the lab

- After an Orchestrator upgrade, which of your calls still work?

Record results in `lessons-learned/edgeconnect.md`.
