# Kastabala Skills

Kastabala Skills is a workspace for developing Codex skills that can be used either inside this repository or installed globally for reuse across projects.

## Repository Layout

- `.agents/skills/<skill-name>/SKILL.md` is the required entrypoint for a repo-discoverable skill.
- `.agents/skills/<skill-name>/agents/openai.yaml` is optional UI metadata for skill lists.
- `.agents/skills/<skill-name>/references/` stores optional docs that should be loaded only when needed.
- `.agents/skills/<skill-name>/scripts/` stores deterministic helper scripts.
- `.agents/skills/<skill-name>/assets/` stores templates or binary resources used by a skill.
- `.compound-engineering/config.local.example.yaml` documents available Compound Engineering local settings.
- `.compound-engineering/config.local.yaml` is machine-local and ignored by git.

## Current Skills

The maintained inventory lives in `.agents/skills/README.md` so this root README can stay focused on repository orientation.

## Project-Based Installation

For the dedicated skill installation guide, see `.agents/skills/README.md`.

Use project-based installation when a skill should apply only to this repository or to another specific repository.

1. Copy or create the skill under the target repository:

   ```bash
   mkdir -p .agents/skills
   cp -R /path/to/skill .agents/skills/<skill-name>
   ```

2. Verify the required entrypoint exists:

   ```bash
   test -f .agents/skills/<skill-name>/SKILL.md
   ```

3. Start Codex from inside the target repository. Codex discovers repo skills from `.agents/skills`.

4. Invoke explicitly when needed:

   ```text
   $<skill-name>
   ```

## Global Installation

Use global installation when a skill should be available across projects.

Codex installations commonly load global skills from `~/.codex/skills`. Some local agent setups also use `~/.agents/skills`; check your active skill roots if both exist.

Install to Codex global skills:

```bash
mkdir -p ~/.codex/skills
cp -R .agents/skills/<skill-name> ~/.codex/skills/<skill-name>
```

Install to the alternate agent skill root when your environment uses it:

```bash
mkdir -p ~/.agents/skills
cp -R .agents/skills/<skill-name> ~/.agents/skills/<skill-name>
```

After installing, restart the agent session so the skill registry refreshes.

## Creating A Skill

1. Create `.agents/skills/<skill-name>/`.
2. Add `SKILL.md` with YAML frontmatter:

   ```markdown
   ---
   name: skill-name
   description: Front-loaded trigger description for when this skill should be used.
   ---
   ```

3. Keep `SKILL.md` focused on the activation rules and workflow.
4. Add optional folders only when needed:
   - `references/` for conditional background docs.
   - `scripts/` for deterministic checks or repeated operations.
   - `assets/` for templates or binary resources.
   - `agents/openai.yaml` for UI metadata, policy, or dependencies.
5. Run the skill's validator if it has one:

   ```bash
   .agents/skills/<skill-name>/scripts/check.sh
   ```

## Validation

Validate every repo skill:

```bash
scripts/check-skills.sh
```

Validate the example skill:

```bash
.agents/skills/example-skill/scripts/check.sh
```

Validate the PixelYourSite skill:

```bash
.agents/skills/pixelyoursite-wordpress-ads/scripts/check.sh
```

Re-check Compound Engineering setup with the CE setup skill:

```text
$compound-engineering:ce-setup
```

## Git Notes

Commit these files:

- `.agents/skills/**`
- `.compound-engineering/config.local.example.yaml`
- `.gitignore`
- `AGENTS.md`
- `README.md`
- `scripts/check-skills.sh`

Do not commit:

- `.compound-engineering/config.local.yaml`
- `docs/**`
