# AGENTS.md

Guidelines for AI coding agents maintaining `useful-stuff` and applying its updates across owned systems.

## Repository Purpose

This is a personal, **public** repository for sharing reusable scripts, AI agent skills, configuration snippets, and helper data across macOS, Linux, and Windows / WSL machines. It is primarily maintained by AI agents.

## Non-Negotiable Security Rules

Because this repository is **public**:

- Never commit secrets, API keys, tokens, passwords, private keys, certificates, `.env` files, internal/corporate URLs, private hostnames/IPs, or proprietary/work-confidential data.
- Never commit machine-specific usernames, absolute home directories (such as `/Users/<name>` or `C:\Users\<name>`), or local host identifiers. Use `$HOME`, `~`, or environment-agnostic placeholders instead.
- Never weaken `.gitignore` or commit files matching ignored credential/key patterns.
- Always inspect `git status`, `git diff`, and untracked files for accidental leaks before committing or finishing a task.

## Repository Conventions

- **Inventory & docs**: Whenever you add, rename, remove, or significantly change a script, skill, or shared file, update `## Contents` in `README.md` (and any relevant usage/OS notes).
- **Shell scripts (`*.sh`)**:
  - Use LF line endings (`.gitattributes` enforces `eol=lf` for `*.sh`).
  - Ensure scripts are executable (`chmod +x`) when meant to be run directly.
  - Prefer portable Bash/POSIX patterns and check `bash -n <script>` (plus `shellcheck` if installed) after editing.
  - Handle dirty worktrees, missing branches, and non-zero exits safely rather than silently proceeding.
- **Cross-platform awareness**: Account for macOS, Linux, WSL, and native Windows (PowerShell / Git Bash). Do not assume macOS-only tools, flags, or paths without noting alternatives or guarding them.
- **Agent skills (`.agents/<skill-name>/SKILL.md`)**: Keep each skill self-contained with valid YAML frontmatter (`name`, `description`) and public-safe instructions.
- **Keep it simple and clean**: Prefer direct, readable implementations over speculative abstractions or redundant wrappers. Do not leave temporary or scratch files in the repository.

## Primary Agent Workflows

### 1. Authoring or Updating Repo Content

1. Inspect `README.md` and existing files first to match style and reuse patterns.
2. Make focused changes, keeping everything public-safe and cross-platform.
3. Update `README.md` (`## Contents` and setup/OS notes if applicable).
4. Validate modified scripts/files (e.g., `bash -n` on shell scripts) and review `git status` and `git diff`.
5. Only commit or push when explicitly asked by the user.

### 2. Replicating Updates on Another Machine ("Handle the Updates")

When asked to pull or apply updates from this repository on a local machine:

1. Check `git status` before pulling so local work is not overwritten; run `git pull --ff-only` when clean (or `git fetch origin` and inspect `origin/main` first if local changes exist).
2. Inspect recent commits (`git log -n 10 --stat`, `git show <commit>`, or `git diff <commit>..HEAD`) to see everything that changed.
3. Map each updated item to the current OS/shell without clobbering local customizations:
   - `*.sh` scripts: ensure `+x` and link/copy into `~/.local/bin` or `~/bin` if intended for global CLI use (or use WSL / Git Bash on Windows).
   - `.agents/` skills: sync into the local agent skills directory (e.g., `~/.agents/skills/` or the local tool's equivalent) while preserving unrelated local skills.
   - Configs and docs: translate OS-specific paths, package managers, and shell profiles rather than copying literally.
4. Compare against existing local files before overwriting; merge carefully or ask the user when local customizations conflict.
5. Verify installed scripts/paths and report what was applied, skipped, or needs manual follow-up.
