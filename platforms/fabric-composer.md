# Fabric Composer jump start

HPE Aruba Networking Fabric Composer (AFC): data center fabric orchestration for AOS-CX. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| The instance's own API Explorer | In the Fabric Composer UI: **?** menu > API Explorer | Exact endpoints for that release |
| Getting started with the AFC API | https://developer.arubanetworks.com/afc/docs/getting-started-with-the-afc-api | Tokens, first calls |
| AFC developer hub | https://developer.arubanetworks.com/afc/docs | Python SDK (`pyafc`), Ansible, examples |
| API reference | https://developer.arubanetworks.com/afc/reference | Endpoint list, OpenAPI schema |

If sources disagree, the instance's own API Explorer wins.

## Access (used by Start Here, stage 4)

1. **Lab instance:** confirm one the user may change. Never production.
2. **Account:** a user with the least privilege that works, stored in a file ignored by Git.
3. **Token:** request one as the getting-started guide describes.
4. **Check:** read the software version (the guide lists an endpoint that needs no login), then list fabrics with the token.

## Grounding

- Confirm the Fabric Composer release and the switch firmware it supports.
- Before writing code, find each endpoint in the API Explorer and cite it.
- Fabric Composer configures the switches: don't also change them directly, or they drift.

## Orientation: questions to look up, not answers to trust

- How long does a token last, and where is that set?
- How are fabrics, switches and their UUIDs related?
- Which changes apply at once, and which need a separate step?

## Prove it in the lab

- What happens to a long-running script when its token expires midway?

Record results in `lessons-learned/fabric-composer.md`.
