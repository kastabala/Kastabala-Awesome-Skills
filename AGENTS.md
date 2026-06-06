# Kastabala Skills

This repository is for developing Codex/agent skills.

## Project Layout

- `.agents/skills/<skill-name>/SKILL.md` is the required entrypoint for each repo-discoverable skill.
- `.agents/skills/<skill-name>/agents/openai.yaml` is optional UI metadata for skill lists.
- `.agents/skills/<skill-name>/references/` stores optional docs that should be loaded only when needed.
- `.agents/skills/<skill-name>/scripts/` stores deterministic helper scripts.
- `.agents/skills/<skill-name>/assets/` stores templates or binary resources used by a skill.
- `.compound-engineering/config.local.example.yaml` documents available CE local settings.
- `.compound-engineering/config.local.yaml` is machine-local and must stay ignored.

## Skill Authoring Rules

- Keep `SKILL.md` concise and procedural; move detailed background into `references/`.
- Create `references/`, `scripts/`, `assets/`, or `agents/openai.yaml` only when the skill actually needs them.
- Include only files that directly support the skill. Avoid extra README, changelog, placeholder, or installation-guide files inside a skill folder.
- Prefer reusable scripts for fragile or repeated operations.
- Keep examples small and task-focused.
- Validate metadata after editing: the frontmatter `name` and `description` must be non-empty.
- Front-load the `description` with the exact task or user request that should activate the skill. Avoid placeholder text such as "Replace with".

## Compound Engineering

Use `compound-engineering:ce-setup` to re-check environment health and repo-local config.
Use CE review skills for plan/code review when a skill change needs an independent pass.
