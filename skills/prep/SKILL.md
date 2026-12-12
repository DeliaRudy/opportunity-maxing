---
description: Prepare one opportunity from the Opportunity Maxing tracker. Re-verifies the official page and builds a Plan doc with a dated checklist, which profile facts answer which question, and the TBCs to fill.
argument-hint: "<ID, e.g. OPP-004 or HCK-002>"
arguments: [id]
disable-model-invocation: true
---

# Opportunity Maxing: prep $id

Read `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/SKILL.md` for the rules that apply in every mode, then follow its **Prep** section for row `$id`, using section 6 of `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/hunting.md`.

If no ID was given, read the tracker, list the rows with `Track? = Y` or Status `Preparing` by deadline, and ask which one.

Never write the user's essays unless they ask, and never submit anything.

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this same plugin instead: it has the same rules and reference files.
