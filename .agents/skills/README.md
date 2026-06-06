# Skill Installation

This guide explains how to install skills from this repository either for one project or globally across agent sessions.

The maintained inventory of repo skills is below. Add one row here for each new skill.

## Inventory

| Skill | Path | Category | Trigger Surface | Validation | Maintenance Note |
| --- | --- | --- | --- | --- | --- |
| `example-skill` | `.agents/skills/example-skill` | Skill authoring | Creating a concise, validated Codex skill template | `.agents/skills/example-skill/scripts/check.sh` | Keep minimal and template-focused. Do not add product-specific examples here. |
| `pixelyoursite-wordpress-ads` | `.agents/skills/pixelyoursite-wordpress-ads` | Marketing measurement | PixelYourSite Professional setup/debug for WordPress, WooCommerce, GA4, Google Ads, Meta Pixel/CAPI/domain verification, GTM, automatic/custom events, subdomains, UTMs, and conversion diagnostics | `.agents/skills/pixelyoursite-wordpress-ads/scripts/check.sh` | Refresh official docs in `references/source-map.md` before changing detail-sensitive platform guidance. Keep live-account mutation out of scope. |

## Skill Package Shape

Each skill is a directory:

```text
<skill-name>/
├── SKILL.md
├── agents/openai.yaml
├── references/
├── scripts/
└── assets/
```

Only `SKILL.md` is required. The other files and folders are optional and should exist only when the skill needs them.

## Validate Skills

From the repository root, validate every repo skill:

```bash
scripts/check-skills.sh
```

The repo-level validator checks generic skill metadata and runs each skill's own `scripts/check.sh` when present.

## Project-Based Install

Install a skill into a single repository when it should be available only for that project.

From the target repository:

```bash
mkdir -p .agents/skills
cp -R /path/to/kastabala-skill .agents/skills/<skill-name>
```

Expected result:

```text
target-repo/
└── .agents/
    └── skills/
        └── <skill-name>/
            └── SKILL.md
```

Validate:

```bash
test -f .agents/skills/<skill-name>/SKILL.md
```

Then start Codex from inside the target repository. Repo-local skills are discovered from `.agents/skills`.

## Global Install

Install a skill globally when it should be available across projects.

Codex global skill root:

```bash
mkdir -p ~/.codex/skills
cp -R /path/to/kastabala-skill ~/.codex/skills/<skill-name>
```

Alternate local agent skill root, when your environment uses it:

```bash
mkdir -p ~/.agents/skills
cp -R /path/to/kastabala-skill ~/.agents/skills/<skill-name>
```

Restart the agent session after a global install so the skill registry reloads.

## Installing This Example Skill

Project-local install into another repository:

```bash
mkdir -p /path/to/target-repo/.agents/skills
cp -R .agents/skills/example-skill /path/to/target-repo/.agents/skills/example-skill
```

Global install for Codex:

```bash
mkdir -p ~/.codex/skills
cp -R .agents/skills/example-skill ~/.codex/skills/example-skill
```

## Updating An Installed Skill

Back up the installed skill directory, then copy the latest version:

```bash
mv /path/to/target/.agents/skills/<skill-name> /path/to/target/.agents/skills/<skill-name>.bak
cp -R .agents/skills/<skill-name> /path/to/target/.agents/skills/<skill-name>
```

For global Codex installs:

```bash
mv ~/.codex/skills/<skill-name> ~/.codex/skills/<skill-name>.bak
cp -R .agents/skills/<skill-name> ~/.codex/skills/<skill-name>
```

Restart the agent session after updating a global install.
