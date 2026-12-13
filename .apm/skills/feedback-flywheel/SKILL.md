---
name: feedback-flywheel
description: Use whenever you're in an active user session, as a session is wrapping or you detect changes to AGENTS.md (or similar files).
---

# Feedback Flywheel

Allows agents to "self-improved" based on human feedback at the end of a session or whenever it realizes changes were done to its set of instructions (such as a `AGENTS.md` or a `CLAUDE.md` file).

Project-specific guardrails or guidance (be it human or agent focused) should take precedence over the conventions outlined in this skill.

This skill supports the following routines (which may be provided as an argument when invoking this skill):

- `init`: create files needed to make this skill work
- `give-feedback`: gathers feedback and acts on it
- `reflect`: looks at past changes on harness files, gathers feedback on why the changes happened and capture it into the feedback store
- `retro`: builds a "report" based on the feedback store for a team to run a retrospective on

## Important files and Guidelines

For this skill consider keep the following files / repositories within the repository and outside of `.gitignore`:

- `.agents/feedback/` - main directory for whatever is done with this skill
- `.agents/feedback/sessions.jsonl` - a `JSONL` (append-only) file to store decisions made during feedback sessions

Guidelines for you, the LLM, as you act using this skill:

- Whenever you commit changes due to this skill (be it to an instructions file or )

## Routine: `init`

Purpose: Scaffold the files that are maintained by this skill on a project.

Instructions:

1. Create the `.agents/feedback/sessions.jsonl` file, empty
2. Ensure the newly created file isn't filtered by `.gitignore`
3. If it is: prompt the user if it's okay to "un" ignore that file as it'll serve as the raw storage for feedback

Once you're done commit this as a single commit, authored by you (the LLM) and not by the user.

> If there are no commit guidelines in the repository use the following message: `chore(feedback-flywheel): initialize skill`

## Routine: `give-feedback`

WIP

## Routine: `reflect`

WIP

## Routine: `retro`

WIP
