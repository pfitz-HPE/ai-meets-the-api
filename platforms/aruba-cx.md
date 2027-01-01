# Aruba CX switches jump start

The REST API on AOS-CX switches themselves. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| The switch's own API docs (Swagger UI) | Built into each switch; see the guide below | Exact endpoints for that switch's firmware version |
| AOS-CX API guides | https://developer.arubanetworks.com/aoscx/docs/introduction | Enabling the API, login, sessions |
| API methods and best practices | https://developer.arubanetworks.com/aoscx/docs/api-methods-features | What each HTTP method does on CX |
| Swagger UI guide | https://developer.arubanetworks.com/aoscx/docs/aos-cx-swagger-ui | How to open the built-in API docs |
| Python SDK (`pyaoscx`) | https://github.com/aruba/pyaoscx | How calls are made in Python |
| SDK getting started | https://developer.arubanetworks.com/aoscx/docs/getting-started-with-pyaoscx-v2 | Install and first script |

The developer hub has a version picker: pick the one matching the switch's firmware. If sources disagree, the switch's own Swagger UI wins.

## Access (used by Start Here, stage 5)

1. **Lab switch:** confirm one the user may change. Never a production switch.
2. **Enable the API:** follow the current guide for the switch's firmware.
3. **Credentials:** a local or RADIUS account with the least privilege that works, stored in a file ignored by Git.
4. **Check:** log in, read the firmware version, log out.

## Grounding

- Confirm the firmware version first; endpoints and API versions depend on it.
- Before writing code, find each endpoint in that switch's Swagger UI and cite it.
- Is the switch managed by Central or by Mist? Then change it there, not on the switch.

## Orientation: questions to look up, not answers to trust

- How is the API enabled, and on which VRF?
- How does login work for this firmware, and what does each session need?
- How many concurrent sessions does the switch allow?
- Which API versions does this firmware support?
- Does PUT replace a whole resource or merge into it?

## Prove it in the lab

- What happens when a script forgets to log out, several times in a row?
- What does a PUT with a partial body do to the fields left out?

Record results in `lessons-learned/aruba-cx.md`.
