---
name: c4-model
description: Use when creating, updating or reviewing software architecture diagrams or models - C4 diagrams (system context, container, component, deployment, dynamic), Structurizr workspaces and `.dsl` files, or requests to document or visualise how a system fits together, even if C4 is not mentioned. Also use when a code change adds, removes or rewires a service, datastore, queue or external integration in a repository that has a C4 model.
---

# C4 Model

Describe software architecture with the [C4 model](https://c4model.com), kept as code with [Structurizr](https://docs.structurizr.com).

Project-specific guardrails or guidance (be it human or agent focused) should take precedence over the conventions outlined in this skill.

## Why Structurizr

C4 is a model first and a set of diagrams second. Hand-drawn diagrams (Mermaid, PlantUML, draw.io) repeat the same elements in every file, so a rename has to be applied everywhere and the diagrams drift apart. A Structurizr DSL workspace defines each element and relationship once and renders every view from it, and the file can be diffed, reviewed and validated like code.

So, by default, the source of truth is a Structurizr DSL workspace and any other diagram format is generated from it.

- No C4 model yet: create a Structurizr workspace, and say in one line why.
- C4 diagrams already exist in another format: do what was asked, then suggest migrating. Do not migrate or delete them without agreement.
- The user or the project chose another tool: respect that. Mention the trade-off once, apply the C4 rules from this skill, and drop the subject.

## Workflow

1. **Look for an existing model**: `*.dsl` files containing `workspace`, `workspace.json`, and C4 diagrams in docs. Extend what is there instead of starting a second model.
2. **Gather facts** from the code and configuration: entry points, compose / Kubernetes / IaC files, connection strings (names only, never values), API clients, queue publishers and consumers. Ask the user about what the repository cannot show, such as the people who use the system and why. Do not invent elements; list your assumptions.
3. **Write or update the workspace**. To start one:
   1. Copy [assets/workspace.dsl](assets/workspace.dsl) to `docs/architecture/workspace.dsl` (or the project's docs location) and replace the example elements.
   2. Add the entries of [assets/structurizr.gitignore](assets/structurizr.gitignore) to a `.gitignore` in the same folder, creating the file if needed and skipping lines already present. The local UI and exports write cache, logs and a `workspace.json` there; ignoring them keeps diffs down to the `.dsl`.
   3. Check that `git status` shows `workspace.dsl` and `.gitignore` only, before committing.
4. **Validate** every change, then **inspect**:

   ```bash
   docker run --rm -v "$PWD/docs/architecture:/usr/local/structurizr" structurizr/structurizr:2026.10.26 validate -workspace workspace.dsl
   docker run --rm -v "$PWD/docs/architecture:/usr/local/structurizr" structurizr/structurizr:2026.10.26 inspect -workspace workspace.dsl
   ```

   Validation errors must be fixed. Inspection findings are advice, even though they are labelled `ERROR` and make the command exit non-zero: fix the ones that are cheap and true, report the rest (missing documentation and decisions are common in a new model).
5. **Let the user see it**: offer to set up the local UI with [assets/compose.structurizr.yaml](assets/compose.structurizr.yaml).

## Layout is automatic

This skill is opinionated: diagrams are laid out by Structurizr, never by hand.

- Every view declares `autoLayout`. A view without it has no layout and renders badly.
- The local UI runs read-only, so nobody drags boxes around and layout changes cannot end up in the repository. The compose asset takes care of that.
- If a view is hard to read, fix the model: split the view, filter it with `include` / `exclude`, or tune `autoLayout`'s direction and spacing. Do not work around it with manual positioning.

## Which views to create

| View | Question it answers | Create it |
| --- | --- | --- |
| System context | Who uses the system and what does it depend on? | Always |
| Container | Which applications and datastores make it up? | Almost always |
| Component | What is inside one container? | Only when asked, or when a container is hard to understand |
| Code | How is a component implemented? | Don't; let the IDE generate it |
| System landscape | How do the organisation's systems relate? | When there are several systems |
| Deployment | Where do the containers run? | When infrastructure matters |
| Dynamic | How do elements collaborate in one scenario? | For flows that are not obvious |

## References

- [references/c4-concepts.md](references/c4-concepts.md): read when deciding what is a system, container or component, or when reviewing a model.
- [references/structurizr-dsl.md](references/structurizr-dsl.md): read before writing or editing DSL.
- [references/structurizr-workflow.md](references/structurizr-workflow.md): read for the local UI, layout, exports, CI, publishing and migrating from other formats.

## Assets

- [assets/workspace.dsl](assets/workspace.dsl): starter workspace.
- [assets/compose.structurizr.yaml](assets/compose.structurizr.yaml): local UI.
- [assets/structurizr-validate.yml](assets/structurizr-validate.yml): GitHub Actions check, to be copied to `.github/workflows/`.

The image tag in these files was current when the skill was written. When adding them to a project, check for a newer release and pin that instead.
