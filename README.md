# useful-stuff

A personal, **public** repository for sharing reusable scripts, AI agent skills, configuration snippets, and helper data across multiple owned systems (macOS, Linux, and Windows / WSL).

## Public Repository & Security Rules

This repository is **public**. Before adding, committing, or pushing anything:

- Never commit secrets, API keys, tokens, passwords, private keys, certificates, `.env` files, internal/corporate URLs, private hostnames/IPs, or proprietary data.
- Always inspect `git status`, `git diff`, and untracked files before committing.
- Keep machine-specific credentials and local overrides outside this repository.

## Contents

Update this list whenever new scripts, skills, or shared data are added:

- `AGENTS.md` - Guidelines for AI coding agents maintaining this repository and applying updates across machines.
- `sync-wt.sh` - Bash script that updates a clean git worktree by fetching `origin --prune`, deriving the target branch from the worktree directory name (stripping an optional `-junie-agent` suffix), switching to that branch, and fast-forward merging `origin/main`.
- `.agents/learn-german/SKILL.md` - Agent skill providing German B2/C1 guidance (idiomatic translations, grammar, register, and technical terminology).
- `.gitignore` - Ignores common OS artifacts and secret/key file patterns across macOS, Linux, and Windows.
- `.gitattributes` - Keeps LF line endings for `*.sh` scripts so they stay runnable across Windows, WSL, Linux, and macOS.

## Cross-Machine Workflow

### 1. Publishing updates from a source machine (e.g., macOS)

1. Add or update scripts, agent skills, or documentation in this repository.
2. If an item needs specific installation steps or differs between macOS, Linux, and Windows/WSL, document those details in this README or alongside the file.
3. Review `git status` and `git diff` to verify no secrets or sensitive local paths are included.
4. Commit and push to `origin/main`.

### 2. Replicating updates on another machine (e.g., Windows / WSL / Linux / macOS)

1. Pull the latest changes (`git pull --ff-only`).
2. Ask your AI coding agent to review the latest updates and apply them on the current system - for example:
   > Pull the latest changes in `useful-stuff` and handle the updates for this machine.

## Instructions for AI Agents ("Handle the Updates")

When the user asks you to pull or handle updates from this repository on a machine:

1. **Sync and inspect recent changes**
   - Check `git status` first so you do not overwrite uncommitted local work.
   - If the user asked to pull, run `git pull --ff-only` (or fetch and inspect `origin/main` first if local changes exist).
   - Inspect recent commits (`git log -n 10 --stat` and `git show <commit>` or `git diff <last_synced_commit>..HEAD`) to identify everything added or modified.
   - Verify that no secrets or sensitive files are present or staged.

2. **Map each updated item to the current environment**
   - Identify the current OS and shell environment (macOS, Linux, WSL, Windows PowerShell, or Git Bash).
   - **Shell scripts (`*.sh`)**:
     - On macOS, Linux, and WSL: ensure executable permissions (`chmod +x`) and symlink or copy into the user's preferred binary directory on `PATH` (for example `~/.local/bin` or `~/bin`) if intended for global use.
     - On native Windows: run via WSL or Git Bash, preserve LF line endings, and only create a PowerShell/batch wrapper if needed for the local workflow.
   - **Agent skills and guidelines (`.agents/`, etc.)**:
     - Sync updated skills into the local agent configuration directory used on that machine (such as `~/.agents/skills/` or the local tool's equivalent skills/config path) without clobbering unrelated local skills or settings.
   - **Configs, setup steps, and data**:
     - Adapt OS-specific paths (`$HOME`, `~`, `%USERPROFILE%`), package managers (`brew`, `apt`, `winget`, etc.), and shell profiles (`.zshrc`, `.bashrc`, PowerShell `$PROFILE`) rather than blindly copying macOS-only paths.

3. **Apply safely, verify, and report**
   - Compare with existing local files before overwriting; merge or ask the user for confirmation when local customizations conflict.
   - Never copy local secrets into this repository.
   - Run lightweight checks (such as `bash -n sync-wt.sh` or checking installed paths/symlinks) and summarize what was updated, skipped, or needs manual follow-up.