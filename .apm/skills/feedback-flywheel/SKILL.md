---
name: feedback-flywheel
description: Use when the user asks to give or record feedback on a session, or agrees to do so after you offer as the session wraps up.
---

# Feedback Flywheel

Allows agents to "self-improve" based on human feedback at the end of a session or whenever it realizes changes were done to its set of instructions (such as a `AGENTS.md`, a `CLAUDE.md` file or a `apm.yml` definition).

Project-specific guardrails or guidance (be it human or agent focused) should take precedence over the conventions outlined in this skill.

This skill supports the following routines (which may be provided as an argument when invoking this skill):

- `init`: create files needed to make this skill work
- `give-feedback`: gathers feedback and acts on it
- `reflect`: looks at past changes on harness files, gathers feedback on why the changes happened and capture it into the feedback store
- `retro`: builds a "report" based on the feedback store for a team to run a retrospective on

If no routine is provided assume, in order:

1. User meant to `init`, if the repository isn't yet set up for this skill
2. User meant to `give-feedback` for the current session

## Important files and Guidelines

For this skill consider keep the following files / repositories within the repository and outside of `.gitignore`:

- `.agents/feedback/` - main directory for whatever is done with this skill
- `.agents/feedback/sessions.jsonl` - a `JSONL` (append-only) file to store decisions made during feedback sessions

For every "commit" this skill suggests stage only the files touched by this skill. Do not push changes to remote or merge branches as part of this skill.

## Harness files

A harness file is any file in this repository that changes how an agent behaves in a future session: instructions it reads, skills or commands it can invoke, and configuration such as hooks or permissions. File names vary between tools.

If the repository uses [APM](https://microsoft.github.io/apm) look for its `apm.yml` and its instructions, those should be your north-star for harness files in such cases.

### Non-APM Harness

> As of 2026-12-31 this is the most common scenario.

Since APM isn't used you'll need to rely on the LLM's vendor standards and its files.

To find them:

1. Start with the instruction files and skills you know were loaded in this session
2. Add the files those reference, and any others your tool is documented to load
3. If unsure whether a file counts, ask the operator

Only edit files inside this repository. If a file is generated from a source (e.g. by a package manager or compiler), edit the source. If the fix belongs outside the repository, such as in a user-level config, tell the operator and leave it unchanged.

### APM harness

If the repository has an `apm.yml`:

- Edit and create instructions, prompts, agents, skills and hooks under `.apm/`, never in generated or installed copies.
- Don't edit anything that came from a dependency. Tell the operator which package it belongs to, so it can be changed there.
- After editing, regenerate the output as the repository's instructions describe, or with `apm install` followed by `apm compile` if they say nothing, and commit the generated files that are tracked.

## Routine: `init`

Purpose: Scaffold the files that are maintained by this skill on a project.

Instructions:

1. If not clearly stated in the context so far, ensure that the user agrees with initialization. If they decline, stop the skill without creating, changing or committing anything
2. Create the `.agents/feedback/sessions.jsonl` file, empty
3. Ensure the newly created file isn't filtered by `.gitignore`
4. If it is: prompt the user if it's okay to "un" ignore that file as it'll serve as the raw storage for feedback. If they decline, delete the file you just created and stop the skill without committing

Once you're done commit this as a single commit, authored by you (the LLM) and not by the user.

> If there are no commit guidelines in the repository use the following message: `chore(feedback-flywheel): initialize skill`

## Routine: `give-feedback`

Purpose: Gather feedback and enhance your own harness in a controlled manner.

Instructions:

1. Ensure the current goal or the session's goal is clear (to you and the operator)
2. Gather feedback for the goal
3. Capture the feedback into the sessions file
4. Propose changes based on the feedback and have them committed

Before any of these steps: this routine needs an operator who can answer. If none is available (e.g. a non-interactive run), stop the skill without changing any file or committing.

Each step is broken down in the sections below:

### Ensuring the current goal / session's goal is clear

1. Set `proposedGoal` to the main task the operator asked for in this session, not counting small follow-ups or the feedback request itself. If there were several main tasks, list them and ask which one the feedback is about. Only if the operator stated none, infer it from the session context
2. Ask the operator to confirm `proposedGoal` or to correct it
3. Store the confirmed or corrected answer as `goal`. Do not continue until the operator has answered
4. Move into the next step

### Gather feedback for the goal

1. Ask the operator if they have feedback on `goal`. If they have none, stop the skill: do not log an entry (not even an empty one), change any file or commit
2. Prompt the operator for:
 1. What went well on this session?
 2. What didn't go well?
 3. Any suggestions on what to improve?
3. Keep the answers in mind as `capturedFeedback`. Record only what the operator said: leave unanswered questions as empty lists and never write feedback on their behalf.
4. Move into the next step

### Capture feedback into the sessions' file

1. Use the [session asset](./assets/session.json) as a template
2. Replace every `<placeholder>` in the template, using only these sources. None of the placeholders may remain in the entry:
  - `goal`: the confirmed `goal`
  - `user`: the output of `git config user.name`
  - `agentTool` and `model`: what your context states about the tool and model you are running as
  - `timestamp`: the output of `date -u +%Y-%m-%dT%H:%M:%SZ`
  - `good`, `bad` and `suggestions`: from `capturedFeedback`, one string per point, or `[]` if there are none
  - If a source for `user`, `agentTool`, `model` or `timestamp` gives nothing, write `"unknown"`. Do not guess
3. Write the entry as compact JSON on a single line. Inside string values, escape `"` as `\"`, `\` as `\\`, and write line breaks as `\n`
4. Before saving, show the operator the entry in a readable form (goal, user, what went well, what didn't, suggestions) and ask something like "Hey, did I get this right?". Mention that it will be committed to the repository
  1. If they correct or remove something, update the entry and ask again
  2. If they don't want it saved, stop the skill without writing or committing anything
  3. Continue only once they confirm
5. Append that line to `.agents/feedback/sessions.jsonl` without rewriting existing lines. Use your file editing tool or a method that does not let a shell interpret the content, and make sure the new entry starts on its own line
6. Read the appended line back and check that it is valid JSON. If a JSON tool is already available (e.g. `jq`, `python`, `node`), use it. Otherwise check it by eye. Never install anything for this
7. Commit it as the Operator but Co-Author as yourself
8. Move into the next step

### Propose changes and commit

1. Gather context from the existing [harness files](#harness-files)
2. Given the context you gathered and the feedback you received, answer all four questions below; do not stop at the first "yes":
  1. Are there instructions that contradict the expected result?
  2. Are there instructions that could be removed from the harness that would improve the next session?
  3. Are there instructions that could be updated in the harness that would improve the next session?
  4. Are there instructions missing from the harness that could be added to improve the next session?
3. Consolidate your answers into a single plan of changes to the harness, ordered by the question they came from (1 is the highest priority, 4 the lowest). If all answers are "no", tell the operator and stop the skill
4. Provide the plan to the operator (in the best possible way your agent tool allows) for review. Do not edit any harness file before the operator explicitly approves the plan
5. Based on the operator's review:
  1. If the operator approves the plan: apply it, only as approved
  2. If the operator suggests changes: revise the plan and go back to step 4
  3. If the operator rejects the plan: stop the skill without editing harness files. The feedback entry already committed stays
  4. If the answer is unclear: ask again; do not treat it as approval
6. Commit the applied changes as yourself (the LLM) and do not Co-Author the operator

## Routine: `reflect`

Not implemented yet. Tell the user and stop the skill; do not improvise this routine.

## Routine: `retro`

Not implemented yet. Tell the user and stop the skill; do not improvise this routine.
