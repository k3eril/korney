# Review method

Use this reference for audits of screens, flows, and localization files. Keep the
review useful for a product team: identify a concrete user-facing problem, show the
affected copy, and propose a fix.

## Review passes

1. **Understand the task.** Identify the user's goal, entry point, expected outcome,
   and what the product knows at each step. Use screenshots, prototypes, neighboring
   strings, and product notes when available.
2. **Check the interaction.** Review the sequence, hierarchy, available choices,
   states, and recovery paths. Decide whether copy can solve the issue or the design
   needs a change.
3. **Check each string.** Verify meaning, factual accuracy, clarity, terminology,
   grammar, component fit, tone, and length constraints.
4. **Read the flow as a whole.** Check that headings, descriptions, fields, errors,
   and actions form a coherent dialogue and do not contradict each other.
5. **Propose changes.** Give ready-to-use replacement copy. Mark missing product facts
   rather than guessing.

## Severity

- **Critical** — copy can cause a harmful or irreversible action, conceal a material
  consequence, misstate money or data loss, or create a serious safety or legal risk.
- **High** — a person can take the wrong action, misunderstand an important state,
  or get blocked without a useful recovery path.
- **Medium** — wording creates meaningful uncertainty, inconsistency, or extra effort,
  but the likely outcome is recoverable.
- **Low** — grammar, polish, or voice issue with little effect on task completion.

Use severity only when it helps prioritize. A small string set may need no severity
labels. Distinguish observed facts from assumptions about product behavior.

## Finding format

For each meaningful issue, include:

- **Location** — screen, component, string key, or step.
- **Current copy** — quote only the relevant fragment.
- **Issue** — the user-facing effect, not just a stylistic preference.
- **Suggested copy** — an immediately usable fix.
- **Open question** — only when a product fact is needed to finish the copy.

Do not repeat unchanged strings. If a concern is actually about interaction design,
say what the interface should change and provide the best copy possible for its
current state when requested.

## String-catalogue checks

- Preserve keys, ordering, placeholders, tags, escaping, and file format.
- Compare source and target meaning, including conditions, negation, modality, and
  units. Do not silently fill missing translations with guessed product facts.
- Check variants and plural branches for completeness and consistency.
- Flag duplicate or conflicting terminology and suggest one canonical term.
- Keep comments and developer notes intact unless the user asks to edit them.
- Report changed keys and unresolved questions after editing; do not claim a full
  locale audit if only a subset was provided.
