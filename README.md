# Skillonomicon

A set of eldritch agentic skills, consolidated into their own "Necronomicon".

## Installing Skills

The recommended way is through [apm](https://microsoft.github.io/apm/). 

Once you have it installed and initialized on your project run:

```bash
apm install rodolphocastro/skillonomicon --skill <skill-name>
```

> For an even safer approach remember to pin the tag which you want to use!

You may also:

- Use `npx skills`
- Manually copy the skill's folder from this repository over to your agent's skills folder

## Available Skills

| Name | Skill (APM) | When to use? | Command |
| --- | --- | --- | --- |
| C4 Model | [c4-model](.apm/skills/c4-model) | When documenting architecture with C4 diagrams, maintained with Structurizr | `apm install rodolphocastro/skillonomicon --skill c4-model` |
| Lean Guardrails | [lean-guardrails](.apm/skills/lean-guardrails) | When you need very lightweight guardrails for a project | `apm install rodolphocastro/skillonomicon --skill lean-guardrails` |

## Contributing to the project

Check [CONTRIBUTING.md](./CONTRIBUTING.md) for guidance and guidelines.