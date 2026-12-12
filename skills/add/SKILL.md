---
description: Add one opportunity the user found to their Opportunity Maxing tracker. Opens the official page, checks it, scores fit and writes one row (or updates the duplicate).
argument-hint: "<link to the opportunity>"
arguments: [url]
disable-model-invocation: true
---

# Opportunity Maxing: add $url

Read `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/SKILL.md` for the rules that apply in every mode, then follow its **Add** section for:

$url

Use sections 4 and 5 of `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/hunting.md` to verify and score it, and the column layout in `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/workspace-setup.md` to pick the tab and fill the row. If the link is an aggregator, find the official page and use that as the Link. If no link was given, ask for one.

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this same plugin instead: it has the same rules and reference files.
