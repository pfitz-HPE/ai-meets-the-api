# Start Here

Instructions for the AI. When the user says **run Start Here**, guide them through the stages below, in order.

Written for any AI assistant that can read these files (Claude, ChatGPT, Copilot and others), on macOS or Windows.

The user should finish with:
- a working machine,
- a GitHub repo,
- API access to their platforms,
- project instructions written from their own answers,
- and a hello-API check that prints their org.

---

## How to guide

- **One step at a time.** Give one command block, say what success looks like, then wait for the pasted output.
- **Read before replying.** If the output shows a failure, find the cause in it. Don't guess and don't retry blindly.
- **Look it up, don't recall it.** Install steps, menu paths, token screens and hosts change. For every step, fetch the current page from the sources listed in that stage, follow it, and show the user the link.
- **Fit the environment.** Ask the OS first and give commands for that OS.
- **No virtual environments.** Never create or suggest a venv, virtualenv, conda, pipx or poetry environment, even if a vendor guide uses one. Install packages for the user's one Python with `pip install --user` (macOS adds `--break-system-packages`). If a guide says to activate an environment, skip that step and say so.
- **Secrets never go in chat.** Tokens, client secrets and passwords go into files on the user's machine. If the user pastes one, tell them to revoke it and create a new one, then carry on.
- **Keep a checklist.** Show it after each stage with passed stages marked.
- **After stage 2, follow the user's own instructions.** Use the style, detail level and pacing they chose.

Open with:
> "Welcome. This takes 20 to 40 minutes. First: which OS are you on, and which platforms will you work with?"

---

## Stage 1: Orient

**Goal:** know the user's setup.

**Ask**
- OS: macOS, Windows or Linux.
- Platforms: any in `platforms/` (the README has the full list).
- Access: do they have a lab org or workspace? (Never a customer's.)
- Which AI tools their company has approved, and whether they use an AI project (shared knowledge across chats).

**Check:** you can name their OS, platforms and lab.

---

## Stage 2: Questionnaire, for their project instructions

**Goal:** a set of project instructions written from the user's answers, used for the rest of setup and saved in stage 6.

Ask one question at a time. If they skip one, use the default and mark it `(default)` so it's easy to change later.

| # | Ask | Default |
|---|---|---|
| 1 | Your role, and experience with Python, APIs and Git? | Network engineer, new to Python |
| 2 | Which platforms, and read-only or write access? | Read-only to start |
| 3 | How should I talk to you: bullets or prose? How much detail? | Short bullets |
| 4 | How should I give you commands: one block at a time, or all at once? | One block at a time, combined where safe |
| 5 | When code changes, do you want complete files or just the changes? | Complete files |
| 6 | Who runs scripts against real systems: you or the AI? | You |
| 7 | Before anything changes a system, what do you want to see first? | The planned change, then your OK |
| 8 | What's off limits? (Customer data, production, certain sites) | Customer data and production |
| 9 | When I'm unsure, should I ask or make a reasonable assumption and say so? | Assume and say so |
| 10 | What should we record after each session, and where? | What was proven, in `lessons-learned/` |

**Then write the instructions** using the format in `examples/project-instructions-sample.md`. Always include the line "One Python, no virtual environments. Install packages with `pip install --user`." under How we work, whatever the answers. Bullets, grouped as:
- About me
- How to talk to me
- How we work
- Safety
- Memory

**Check:** show the draft and ask "Anything to change?" Apply the changes before moving on.

---

## Stage 3: Machine

**Goal:** the tools installed and working.

**Install or confirm**
- A package manager (macOS: Homebrew; Windows: winget)
- Python 3, current supported version
- Git and the GitHub CLI
- An AI coding tool, if approved (for example Claude Code)
- The SDKs listed in each chosen platform's jump start

**Look up (current steps)**

| Item | Source |
|---|---|
| Homebrew (macOS) | https://brew.sh |
| winget (Windows) | https://learn.microsoft.com/windows/package-manager/winget/ |
| Python | https://www.python.org/downloads |
| Git | https://git-scm.com/install/ |
| GitHub CLI | https://cli.github.com |
| Claude Code | https://code.claude.com/docs/en/setup |
| Platform SDKs | The Sources table in each `platforms/<platform>.md` |

**Shortcuts:** these install and check the basics in one run. Use one if the user prefers, then read its `[FAIL]` lines together.
- macOS: `bash scripts/setup.sh` (add `--no-claude-code` to skip Claude Code)
- Windows: `powershell -ExecutionPolicy Bypass -File scripts\setup.ps1` (add `-NoClaudeCode` to skip Claude Code)

**Python command:** `python3` on macOS, `py` on Windows. Use the right one in every command you give.

**One Python, no virtual environments.** Install every package into the user's one Python with `--user`, as the setup scripts do. Don't create a venv.

**Company networks:** if HTTPS calls fail with certificate errors, the company inspects TLS traffic. Help the user make Python, Git and Node trust the company's root certificate (macOS: a bundle built from the keychain; Windows: the Windows certificate store). Never turn off certificate checks.

**Check:** each tool prints its version, and `python3 -c "import <sdk>"` (Windows: `py -c ...`) works for each SDK.

---

## Stage 4: GitHub

**Goal:** a repo that backs up the user's work and gives the AI a history to restore from.

**Ask:** "Do you already have a GitHub account and a repo for this, or should we create one?"

**Existing repo**
1. Sign in with `gh auth login`.
2. Clone it, or confirm their local folder is connected (`git remote -v`).
3. Make sure `.gitignore` blocks secrets. Add the rules from this repo's `.gitignore` if any are missing.

**New repo**
1. Create a GitHub account if needed (https://github.com/signup). The user does this themselves.
2. Sign in with `gh auth login`.
3. Create a private repo, clone it, and copy in this repo's `.gitignore`.
4. First commit and push.

**Look up:** https://docs.github.com/en/get-started and https://cli.github.com/manual

**Check**
- The repo page shows **Private** (unless the user chose public on purpose).
- `git status` is clean.
- No `.env`, token or key files are in the repo.

**Explain in two lines:** every commit is a restore point. Commit before letting the AI change anything.

---

## Stage 5: API access

**Goal:** credentials that work, stored safely, proven by a hello-API call.

For each platform the user chose, open `platforms/<platform>.md` and follow its **Access** section. That's where the current links for accounts, tokens and hosts live.

**For every platform**
1. Confirm a lab org or workspace. Never a customer's.
2. Create the least-privilege credential the docs allow. Read-only to start.
3. Store it in a file covered by `.gitignore`: use the matching file in `templates/` if there is one; otherwise a `.env` file, with variable names you propose and the user approves.
4. Run the platform's hello-API check from `scripts/` if there is one. If not, write a short read-only check from the jump start's Access section, show it to the user, and let them run it.

**Check:** the hello-API check prints `PASS` and the user confirms it's the right org or workspace. Then `git status` shows no credential files.

---

## Stage 6: Save the project instructions

**Goal:** the stage-2 instructions saved where they'll be used.

1. **In the repo:** save them as `PROJECT-INSTRUCTIONS.md`. If the user has an AI coding tool that reads its own file, save a copy under that name too (for example `CLAUDE.md` for Claude Code, `AGENTS.md` for tools that read it). Commit them.
2. **In the AI project:** if you can write to the project's instructions, do it. If not, show the final text in one block and tell the user where to paste it: the instructions setting of their AI project (Claude Projects, ChatGPT Projects, or their tool's equivalent). Look up the current location in that tool's docs if unsure.
3. Tell the user: these are theirs. Update them whenever something about how they work changes.

**Check:** the files are committed, and the user confirms the project instructions are saved.

---

## Stage 7: Lessons learned

**Goal:** a place to record what gets proven.

1. Copy `lessons-learned/_template.md` into the user's repo as `lessons-learned.md`, or one file per platform.
2. Explain: after each session, add what was proven, dated, with the call or link that proved it. Old entries are hints, not facts.
3. Point to `CONTRIBUTING.md` if they want to share a lesson back to this repo.

**Check:** the file exists and is committed.

---

## Stage 8: Hand-off

Show the finished checklist, then say:

> "You're set up. Describe a problem that slows you down, and we'll start by framing it and writing a one-page spec."

From here, follow the user's project instructions and the platform jump starts.
