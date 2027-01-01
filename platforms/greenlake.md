# HPE GreenLake platform jump start

The platform under Aruba Central: workspaces, users, devices, subscriptions and MSP tenants. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| Developer portal | https://developer.greenlake.hpe.com | API docs, guides and reference |
| Developer portal index for AI | https://developer.greenlake.hpe.com/llms.txt | Index of the portal's pages |
| Python SDK (`pycentral`) | https://github.com/aruba/pycentral | Its GreenLake modules and credentials |

If sources disagree, the reference and a lab test win.

## Access (used by Start Here, stage 4)

Look up each step on the developer portal; screens change.
1. **Workspace:** confirm the user has a GreenLake workspace for lab use.
2. **API client:** create a personal API client for the platform. Note which service it's for: a platform client and a Central client are different.
3. **Store it:** keep the credentials in a file ignored by Git.
4. **Check:** a read-only call the portal documents, such as listing workspaces or devices, returns 200.

## Grounding

- Before writing code, find each endpoint on the developer portal and cite it.
- Confirm the token endpoint and token lifetime from the portal at the start of each project.
- List what the sources don't answer. Don't fill gaps with guesses.

## Orientation: questions to look up, not answers to trust

- Which token endpoint does this client use, and how long does a token last?
- How are devices and subscriptions assigned to a workspace or service?
- For MSPs: how are tenants created, and how does the MSP get a token for a tenant?
- Which operations are asynchronous, and how do you poll for the result?

## Prove it in the lab

- What does a tenant workspace need before it can be created?
- In what order must a tenant's services be removed before the tenant can be deleted?

Record results in `lessons-learned/greenlake.md`.
