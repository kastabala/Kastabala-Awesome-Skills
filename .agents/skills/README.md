# Skill Installation

This guide explains how to install skills from this repository either for one project or globally across agent sessions.

Codex skill discovery follows the official Agent Skills behavior: repository skills live under `.agents/skills`, and user-level skills live under `~/.agents/skills`. See https://developers.openai.com/codex/skills.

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

From this repository:

```bash
scripts/install-skill.sh <skill-name> --local /path/to/target-repo
```

Expected result:

```text
/path/to/target-repo/.agents/skills/<skill-name>/SKILL.md
```

Validate:

```bash
test -f /path/to/target-repo/.agents/skills/<skill-name>/SKILL.md
```

Then start Codex from inside the target repository. Repo-local skills are discovered from `.agents/skills`.

## Global Install

Install a skill globally when it should be available across projects.

Codex reads user-level skills from `~/.agents/skills`. Install globally with:

```bash
scripts/install-skill.sh <skill-name> --global
```

Restart the agent session after a global install so the skill registry reloads.

## Installing This Example Skill

Project-local install into another repository:

```bash
scripts/install-skill.sh example-skill --local /path/to/target-repo
```

Global install:

```bash
scripts/install-skill.sh example-skill --global
```

## Updating An Installed Skill

The installer refuses to overwrite an existing skill by default. Use `--replace` to move the existing installation to a timestamped backup and copy the latest version.

```bash
scripts/install-skill.sh <skill-name> --local /path/to/target-repo --replace
```

For global installs:

```bash
scripts/install-skill.sh <skill-name> --global --replace
```

Restart the agent session after updating a global install.

## Optional Remote Install

`npx skills add` can install skills from a remote repository, but this guide keeps the repo-local installer as the default because it validates and copies the checked-out files you can inspect first.
