# Classic Aruba Central jump start

For accounts still on Classic Central. For new Central, use `aruba-central.md`. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## First: which Central?

Ask the user how they sign in and what the UI looks like, then confirm with the docs. Classic and new Central have different base URLs, credentials and APIs. Code for one does not work on the other.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| Getting started with the Classic Central REST API | https://developer.arubanetworks.com/aruba-central/docs/api-getting-started | API Gateway apps and tokens |
| API reference guide | https://developer.arubanetworks.com/central/docs/api-reference-guide | Endpoints, base URL by cluster, trying calls |
| Classic Central programmability FAQ | https://arubanetworking.hpe.com/techdocs/central/2.5.8/content/faqs/programmability-api.htm | Swagger in the UI, API changes between releases |
| Python SDK (`pycentral`) | https://github.com/aruba/pycentral | v1 for Classic; v2 also supports Classic |
| SDK usage | https://developer.arubanetworks.com/central/docs/python-using-api-sdk | Credentials format |

If sources disagree, the Swagger in the user's Central UI wins.

## Access (used by Start Here, stage 4)

1. **Lab account:** confirm one the user may change. Never a customer's.
2. **API Gateway:** find the account's base URL (it depends on the cluster), then create an application and token as the current guide describes.
3. **Store:** the credentials in a file ignored by Git.
4. **Check:** a read-only call, such as listing groups, returns 200.

## Grounding

- Confirm Classic vs new Central before anything else.
- Before writing code, find each endpoint in the account's Swagger or the reference guide and cite it.
- Check the "changes to Classic Central APIs" page for deprecated endpoints.

## Orientation: questions to look up, not answers to trust

- How long do access and refresh tokens last, and how does refresh work?
- What are the daily and per-second rate limits?
- How do groups, templates and UI configuration interact?

## Prove it in the lab

- Does your refresh logic still work the day after the token was created?

Record results in `lessons-learned/aruba-central-classic.md`.
