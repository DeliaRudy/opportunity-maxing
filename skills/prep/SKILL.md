---
description: Prepare one opportunity from the Opportunity Maxing tracker. Re-checks the official page and builds a Plan doc with a dated checklist, which profile facts answer which question, and the TBCs to fill.
argument-hint: "[ID, e.g. OPP-004]"
arguments: [id]
disable-model-invocation: true
---

# Prepare $id

1. Read the rules in `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/SKILL.md`.
2. Follow its **Prep** section for row `$id`, using section 6 of `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/hunting.md`.

No ID given? List the tracked rows by deadline and ask which one.

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this plugin instead. It has the same rules and files.
