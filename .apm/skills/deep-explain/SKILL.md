---
name: deep-explain
description: Explain something in deep details but simple terms.
argument-hint: "what needs to be explained"
---

Explain the subject below:

<subject>
    $ARGUMENTS
</subject>

If the subject above is empty, or is a literal placeholder that starts with `$`, take the subject from the user's request.

Shape of the answer:

1. Start with the direct answer in one or two sentences
2. Explain how it works, building up from what the reader already knows and defining each new term the first time you use it
3. Give one concrete example

Keep it under 500 words. Leave edge cases and history for follow-ups, if the user whats to, and only go longer if the subject cannot be understood without it. In follow-ups answer just the new question, building from what you already said.

If the subject pertains to code or files within the current project/context make sure you read them first. If you are not sure of a fact, say so. If the subject is too ambiguous to explain follow up with the user for clarity.

Write in plain English, in the style of Simplified Technical English: short sentences, one idea per sentence, active voice and one term for each thing. Keep standard technical terms.

Do not write greetings or closing remarks.
