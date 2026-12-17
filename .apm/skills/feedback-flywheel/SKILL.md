---
name: feedback-flywheel
description: Use whenever you're in an active user session, as a session is wrapping or you detect changes to AGENTS.md (or similar files).
---

# Feedback Flywheel

Allows agents to "self-improve" based on human feedback at the end of a session or whenever it realizes changes were done to its set of instructions (such as a `AGENTS.md` or a `CLAUDE.md` file).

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

Purpose: Gather feedback and enhance your own harness in a controlled manner.

Instructions:

1. Ensure the current goal or the session's goal is clear (to you and the operator)
2. Gather feedback for the goal
3. Capture the feedback into the sessions file
4. Propose changes based on the feedback and have them committed

Each step is broken down in the sections below:

### Ensuring the current goal / session's goal is clear

1. Based on the context so far, either:
  1. Check for the latest goal the operator might have stated, keep it in mind as `proposedGoal`
  2. Check the context and infer the goal, keep it in mind as `proposedGoal`
2. Prompt the user to confirm the goal you stored as `proposedGoal` or to reinstate the latest goal
3. Based on the user's response store it as `goal`
4. Move into the next step

### Gather feedback for the goal

1. Confirm if the operator has feedback based on the goal, if the operator has no feedback stop the skill
2. Prompt the user for:
 1. What went well on this session?
 2. What didn't went well?
 3. Any suggestions on what to improve?
3. Keep the results in mind as `capturedFeedback`
4. Move into the next step

### Capture feedback into the sessions' file

1. Use the [session asset](./assets/session.json) as a template
2. Fill out the attributes on the template with what you have kept in mind so far plus context from the session
3. "Squash" the `json` into a single line
4. Append it to `.agents/feedback/sessions.jsonl`
5. Commit it as the Operator but Co-Author as yourself
5. Move into the next step

### Propose changes and commit

1. Gather context from the existing harness files (such as `AGENTS.md` and others)
2. Given the context you gathered and the feedback you received, answer (in order of highest-to-lowest priority):
  1. Are there instructions that contradict the expected result?
  2. Are there instructions that could be removed from the harness that would improve the next session?
  3. Are there instructions that could be updated from the harness that would improve the next session?
  4. Are there instructions missing from the harness that could be added to improve the next session?
3. Consolidate your answers into a single plan on changes that could be done to improve the harness
4. Provide the plan to the operator (in the best possible way your harness allows) for review
5. Based on the operator review:
  1. If the operator disagrees with the plan: stop the skill
  2. If the operator suggests changed to the plan: adopt them
6. Commit the changes as yourself (the LLM) and do not Co-Author the operator 

## Routine: `reflect`

WIP

## Routine: `retro`

WIP
