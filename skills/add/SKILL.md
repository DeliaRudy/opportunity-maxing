---
description: Add one opportunity the user found to their Opportunity Maxing tracker. Checks the official page, scores fit and writes one row, or updates the existing row if it's a duplicate.
argument-hint: "[link]"
arguments: [url]
disable-model-invocation: true
---

# Add $url

1. Read the rules in `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/SKILL.md`.
2. Follow its **Add** section for $url, using sections 4 and 5 of `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/hunting.md` and the columns in `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/workspace-setup.md`.

No link given? Ask for one. An aggregator link? Find the official page and use that.

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this plugin instead. It has the same rules and files.
