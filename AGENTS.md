# AGENTS.md

AIRL vibe-coding skills for Claude Code (AI Research Labs, airl.kz): they take a
non-programmer from an idea to a working product on Firebase. Installed with
`install.sh` into `~/.claude/skills/`, or as the Claude Code plugin `airl-vibe`.

## Layout

- `skills/<name>/SKILL.md` - Russian instructions for Claude; frontmatter `name` equals the folder name
- skills: `airl-start` (runs the three steps), `airl-design`, `airl-architecture`,
  `airl-security`, `airl-deploy`, `airl-vibe-review` (code review)
- `skills/airl-architecture/scripts/airl-firebase.mjs` - Firebase CLI (node, needs only
  `firebase-tools`, which it installs into the user's project)
- `skills/*/references/` - longer guides the skills read on demand
- `.claude-plugin/` - plugin and marketplace manifests (name `airl-vibe`)
- `scripts/validate_skills.py` - shared validator, same file as in aza9908/airl-skills

## Commands

```bash
bash scripts/check.sh                  # run before every commit
python3 scripts/validate_skills.py     # frontmatter, paths, /airl-* links, bash -n, shellcheck, node --check
node skills/airl-architecture/scripts/airl-firebase.mjs help   # safe offline smoke run
bash install.sh                        # installs into ~/.claude/skills (replaces each skill folder)
```

`check.sh` needs python3 and node 20+. shellcheck runs when installed
(`pip install -r requirements-dev.txt`; preinstalled on GitHub runners).
CI: `.github/workflows/checks.yml` runs `bash scripts/check.sh` on pull requests and pushes to `main`.

## Conventions

- Skill text and CLI messages are in Russian, plain language for non-programmers.
- Refer to a skill's own files as `${CLAUDE_SKILL_DIR}/...`.
- Skill names must not clash with aza9908/airl-skills (both install into `~/.claude/skills`):
  that is why code review here is `airl-vibe-review`, not `airl-code-review`.
- `airl-firebase.mjs` uses only node built-ins; it is copied into user projects as
  `scripts/airl-firebase.mjs`, so keep it a single file.
- Commits: small and focused, message in English.

## Do not

- Run `airl-firebase.mjs` commands that touch a real Firebase project (`login`, `setup --project`,
  `seed/users/list --prod`, `domain`, `deploy`) from this repo; `help` and `example` are safe.
- Commit secrets, service-account keys or `.env` files.
- Change the install path or remove the old `airl-code-review` cleanup in `install.sh`
  without checking it keeps the airl-skills skill of that name intact.
