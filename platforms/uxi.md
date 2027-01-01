# UXI jump start

HPE Aruba Networking User Experience Insight: sensors, agents, groups and tests. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| UXI developer hub | https://developer.arubanetworks.com/uxi/docs | Overview, onboarding API, data push |
| Onboarding API overview | https://developer.arubanetworks.com/uxi/docs/onboarding-api | What the API covers, prerequisites, OpenAPI file, rate limit |
| Python SDK (`pyhpeuxi`) | https://developer.arubanetworks.com/uxi/docs/installing-python-package | Install and usage |
| Postman collection | https://developer.arubanetworks.com/uxi/docs/postman-collection | Trying calls before writing code |
| HPE GreenLake developer portal | https://developer.greenlake.hpe.com | Adding sensors to inventory and subscriptions (see the GreenLake jump start) |

If sources disagree, the OpenAPI file linked from the onboarding overview wins.

## Access (used by Start Here, stage 4)

1. **Lab dashboard:** confirm one the user may change. Never a customer's.
2. **Prerequisites:** check the onboarding overview's list; the dashboard may need preparing first.
3. **Credentials:** create an API client and token as the current guide describes. Store them in a file ignored by Git.
4. **Check:** a read-only call, such as listing groups, returns 200.

## Grounding

- The UXI API covers onboarding inside UXI. Inventory and subscriptions live in GreenLake.
- Before writing code, find each endpoint in the current OpenAPI file and cite it.

## Orientation: questions to look up, not answers to trust

- Which API version is current, and is it still marked alpha or beta?
- What's the rate limit?
- How do groups, sensors, agents and tests relate?

## Prove it in the lab

- Move a sensor between groups. How long before its tests change?

Record results in `lessons-learned/uxi.md`.
