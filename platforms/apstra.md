# Apstra jump start

Data center fabric automation. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| The server's own API explorer | In the Apstra UI: Platform > Developers | Exact endpoints for that server's version |
| Apstra documentation | https://www.juniper.net/documentation/product/us/en/apstra | User guide, API overview; pick the matching release |
| Go SDK | https://github.com/Juniper/apstra-go-sdk | How Juniper's own tools call the API |
| Example Python library | https://apstra-api-python.readthedocs.io | Learning examples only; the project says it isn't production-ready |

The API and SDK track the Apstra release. If sources disagree, the server's own API explorer wins.

## Access (used by Start Here, stage 4)

1. **Lab server:** confirm one the user may change, such as a lab or sandbox. Never production.
2. **Account:** a user with the least privilege that works, stored in a file ignored by Git.
3. **Check:** log in through the API and list blueprints.

## Grounding

- Confirm the Apstra version first, then use that version's docs and API explorer.
- Before writing code, find each endpoint in the server's API explorer and cite it.
- Understand blueprints and the graph model before writing changes.

## Orientation: questions to look up, not answers to trust

- How does API login work, and how long does the token last?
- What's the difference between platform APIs and blueprint APIs?
- How do changes move from staged to deployed?
- When should you query the graph instead of calling REST endpoints?

## Prove it in the lab

- What happens to staged changes left uncommitted when a script fails halfway?
- How do you roll back a committed change?

Record results in `lessons-learned/apstra.md`.
