# Working with Structurizr

All tooling is one image, `structurizr/structurizr`, taking a command as its argument. It replaces the older Structurizr Lite, CLI and on-premises products, so do not add `structurizr/lite` or `structurizr/cli` to a project, even though many tutorials still use them. Command reference: <https://docs.structurizr.com/commands>.

## Local UI

Copy [../assets/compose.structurizr.yaml](../assets/compose.structurizr.yaml) next to the project's compose files and adjust the volume path, then:

```bash
LOCAL_UID=$(id -u) LOCAL_GID=$(id -g) docker compose -f compose.structurizr.yaml up
```

Open <http://localhost:8080>. Edit the DSL and reload the page to see changes. If the project has a task runner, expose this and the validation as tasks.

## What to commit

| Path | Commit? | Why |
| --- | --- | --- |
| `workspace.dsl` | Yes | Source of truth |
| `workspace.json` | Yes, once views are laid out by hand | Holds the manual layout |
| `.structurizr/` | No, add to `.gitignore` | Local cache and logs |

Prefer `autoLayout`. Arrange by hand only when the automatic result is unreadable: remove `autoLayout` from that view, drag the elements in the local UI and commit `workspace.json`. Never edit `workspace.json` yourself.

## Exports

Generate other formats when a reader needs them, and do not edit the output:

```bash
docker run --rm -v "$PWD/docs/architecture:/usr/local/structurizr" --user "$(id -u):$(id -g)" \
  structurizr/structurizr:2026.10.26 export -workspace workspace.dsl -format mermaid -output export
```

Formats include `mermaid`, `plantuml/c4plantuml`, `json` and `static` (a website). PNG and SVG need a headless browser: use the image tag with the `-playwright` suffix. Export from `workspace.json` if views have manual layout.

## CI

Copy [../assets/structurizr-validate.yml](../assets/structurizr-validate.yml) to `.github/workflows/`, or run the same `validate` command in the project's CI.

## Publishing

- `export -format static` produces a site for any static host.
- `server` hosts workspaces for a team; upload with `push`. The prebuilt server needs a licence, the other commands are free.

Publishing sends architecture details outside the repository, so only do it when the user asks. Take API keys from the environment, never from committed files.

## Migrating existing diagrams

1. Collect the elements and relationships from all diagrams and merge duplicates.
2. Where diagrams disagree with each other or with the code, ask the user instead of picking.
3. Write the workspace, one view per original diagram, and validate.
4. Show the result. Remove or regenerate the old files only once the user agrees.
