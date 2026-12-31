# Skillonomicon

A set of eldritch agentic skills, consolidated into their own "Necronomicon".

## Installing Skills

The recommended way is through [apm](https://microsoft.github.io/apm/). 

Once you have it installed and initialized on your project run:

```bash
apm install rodolphocastro/skillonomicon --skill <skill-name>
```

For an even safer approach pin the tag which you want to use, by adding `#<tag>` to the package name:

```bash
apm install "rodolphocastro/skillonomicon#v1.0.0" --skill <skill-name>
```

The available tags are listed on the [releases page](https://github.com/rodolphocastro/skillonomicon/releases).

You may also:

- Use `npx skills`
- Manually copy the skill's folder from this repository over to your agent's skills folder

## Available Skills

| Name | Skill (APM) | When to use? | Command |
| --- | --- | --- | --- |
| Deep Explain | [deep-explain](.apm/skills/deep-explain) | When you want something explained in deep detail but simple terms | `apm install rodolphocastro/skillonomicon --skill deep-explain` |
| Feedback Flywheel | [feedback-flywheel](.apm/skills/feedback-flywheel) | When a task or session ends and you want to capture what it taught | `apm install rodolphocastro/skillonomicon --skill feedback-flywheel` |
| Lean Guardrails | [lean-guardrails](.apm/skills/lean-guardrails) | When you need very lightweight guardrails for a project | `apm install rodolphocastro/skillonomicon --skill lean-guardrails` |

## Contributing to the project

Check [CONTRIBUTING.md](./CONTRIBUTING.md) for guidance and guidelines.