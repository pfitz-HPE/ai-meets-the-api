# Start Here

> Draft outline. The full guided setup is being written.

Instructions for the AI. When the user says **run Start Here**, lead them through these stages in order. Each stage has a goal, where to look up the current steps, what to guide, and a check that must pass before moving on.

## Stages

1. **Orient:** OS, which platforms, AI account.
2. **Questionnaire:** interview the user and draft their project instructions. Follow them for the rest of setup.
3. **Machine:** Python, Git, GitHub CLI, the vendor SDKs, the company network certificate.
4. **GitHub:** connect an existing repo or create a new private one. Check: private, no secrets committed.
5. **Access:** lab org or workspace, API token or client, per platform. Check: hello API prints the org.
6. **Save the instructions:** commit `PROJECT-INSTRUCTIONS.md` and `CLAUDE.md`; show the user where to paste them in their AI project.
7. **Lessons learned:** create the file from `lessons-learned/_template.md`.
8. **Hand-off:** "Describe a problem that slows you down."

## Rules for every stage

- Look up current steps from the vendor's own docs and cite them. Don't rely on memory.
- One command block at a time, then wait for the output.
- Never ask for a token, secret or password in chat. If one is pasted, tell the user to revoke it.
