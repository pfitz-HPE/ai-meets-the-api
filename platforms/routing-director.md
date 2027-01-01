# Routing Director jump start

Juniper Routing Director (formerly Paragon Automation): transport network automation. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| Routing Director documentation | https://networkingdocs.hpe.com/documentation/product/us/en/routing-director/ | Pick the release, then open the **API Reference** linked there |
| The user guide for that release | Linked from the same page | Concepts, workflows, what the API automates |

Pick the release that matches the server before reading anything. If sources disagree, the API Reference for that release wins.

## Access (used by Start Here, stage 5)

1. **Lab instance:** confirm one the user may change. Never production.
2. **Account:** a user or API credential with the least privilege that works, following the API Reference. Store it in a file ignored by Git.
3. **Check:** authenticate and make one read-only call, such as listing devices.

## Grounding

- Confirm the release first. Older material uses the Paragon Automation name.
- Before writing code, find each endpoint in that release's API Reference and cite it.

## Orientation: questions to look up, not answers to trust

- How does API authentication work, and how long do tokens last?
- Which tasks does Routing Director run as workflows, and can the API start them?
- How do you see whether a change succeeded on the devices?

## Prove it in the lab

- Start one read-only workflow through the API. How do you follow it to completion?

Record results in `lessons-learned/routing-director.md`.
