# <Platform> jump start

Instructions for the AI. Pointers, not copies: read the sources fresh each session.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| API definition (OpenAPI or similar) | | Source of truth for endpoints and fields |
| Vendor API docs | | Concepts, authentication, limits |
| Official SDK | | How the vendor expects it to be called |
| Release notes or changelog | | What changed since last time |

If sources disagree, the API definition and a lab test win.

## Grounding

- Before writing code, fetch the current definition and cite every endpoint used.
- List what the sources don't answer. Don't fill gaps with guesses.

## Orientation: questions to look up, not answers to trust

- How does authentication work today, and how long do tokens last?
- What are the current rate limits?
- How is configuration organized (org, site, template, scope)?
- Which region or host does this account use?

## Prove it in the lab

Behaviors worth testing before relying on them. Record results in `lessons-learned/<platform>.md`.

## Lessons learned

See `lessons-learned/<platform>.md`.
