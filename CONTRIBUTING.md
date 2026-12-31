# Contributing to Skillonomicon

## Contribution Guidelines

First and foremost: Be nice to other contributors.

Use GitHub Flow, branching out of `main` and returning to it through a Pull Request and a `squash merge`.

Commit Messages should follow the [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) specification.

You are responsible for the quality of your contributions, be it handcrafted or ai-assisted. If you're using AI assistance for most of your contribution please call it out on the pull request.

## Runbooks

Official docs are available under [apm's own website](https://microsoft.github.io/apm/producer/write-primitives/#skills).

### Creating new Skills

1. Scaffold a new folder under `.apm/skills` with the name of the new skill
2. Create a SKILL.md file in that folder
3. Ensure the frontmatter is present on the new file with fields `name` and `description`
4. Make sure the skill's name, in the frontmatter, matches the folder name
5. Add a new row to the skill's table in the [README.md](README.md) file.

> If the skill contains many directives consider splitting it up between a SKILL.md + `references`, `assets` and `scripts` folders.

### Keep the package skills-only

Installing this package must add only the skills the consumer selected. The root package therefore ships skills and nothing else: no instructions, prompts, agents, hooks, MCP or LSP servers, executables, plugin manifests, or dependencies in [apm.yml](apm.yml).

**Why:** the `skills:` filter (`--skill`) narrows skills only. Everything else in a package is installed no matter what the consumer selected. It can end up in their compiled `AGENTS.md`, or configure hooks and MCP servers without asking them.

If you have something which should be invoked by name, such as a prompt, write it as a skill.

The `Skills only` workflow enforces this with an allowlist, because APM reads primitives from many locations (`.apm/`, `.github/`, the repository root and more). If it fails on a harmless file, such as new documentation, add that exact path to the allowlist in [skills-only.yml](.github/workflows/skills-only.yml). Check [APM's package types](https://microsoft.github.io/apm/reference/package-types/) first to be sure APM doesn't deploy it.

### Publishing Versions

1. If your Pull Request changes files under `.apm/` or [apm.yml](apm.yml), bump the `version` in [apm.yml](apm.yml) accordingly:
   1. Major bump for breaking changes
   2. Minor bump for new features
   3. Patch bump for hotfixes
2. Commit the bump on its own commit (usually with a `chore` convention)
3. Merge your changes through a Pull Request, this will squash the commits but is expected

The `Version check` workflow fails a Pull Request which changes those files without setting a higher version than `main`.

Once merged, the `Release` workflow creates the `vx.y.z` tag and the GitHub release, with generated notes, matching the version on `apm.yml`. There's no need to tag by hand.
