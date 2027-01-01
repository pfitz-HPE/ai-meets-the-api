# Mist jump start

Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| API definition (OpenAPI) | https://github.com/mistsys/mist_openapi | Source of truth for every endpoint, field and enum. The file is large: clone or search it, don't load it whole |
| API reference | https://www.juniper.net/documentation/us/en/software/mist/api/http/getting-started/how-to-get-started | Browsable reference |
| Automation guide | https://www.juniper.net/documentation/us/en/software/mist/automation-integration/index.html | Tokens, clouds, rate limits, response codes |
| Python SDK (`mistapi`) | https://github.com/tmunzer/mistapi_python | How calls are made in Python, pagination helpers |
| Example scripts | https://github.com/tmunzer/mist_library | Working patterns to learn from |
| What changed | Releases and commits of the OpenAPI repo above | Diff since your last session |
| Mist MCP server | https://www.juniper.net/documentation/us/en/software/mist/mist-aiops/topics/concept/juniper-mist-mcp-claude.html | Asking questions of a live org without code |

If sources disagree, the OpenAPI definition and a lab test win.

## Access (used by Start Here, stage 4)

Look up each step in the automation guide; menu paths change.
1. **Lab org:** confirm the user has one. Never a customer's org.
2. **Cloud:** find which regional cloud the org is on. The API host must match it. Get the current list of clouds and hosts from the automation guide.
3. **Token:** create the least-privilege token the guide allows. Understand the difference between org tokens and user tokens before choosing.
4. **Store it:** copy `templates/env.example` to `.env` and fill it in. `.env` is ignored by Git.
5. **Check:** run `scripts/hello_mist.py`. It must print `PASS` and the expected org.

## Grounding

- Before writing code, find each endpoint in the current OpenAPI definition and cite it (path and method).
- Confirm authentication, rate limits and pagination from the automation guide at the start of each project.
- List what the sources don't answer. Don't fill gaps with guesses.

## Orientation: questions to look up, not answers to trust

- Which cloud is this org on, and what's the API host?
- Org token or user token, and how does each count against rate limits?
- How does pagination work on list calls?
- How is configuration organized: org, sites, site groups, templates, site variables?
- Which templates apply at org level, and which are assigned per site?
- When an org is cloned, what's copied and what isn't?

## Prove it in the lab

- What does a site-variables update do to existing variables: merge or replace?
- What does a template do when a variable it uses has no value at a site?
- After cloning an org, compare object types and counts with the source.

Record results in `lessons-learned/mist.md`.
