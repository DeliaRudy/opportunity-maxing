---
description: Run the user's Opportunity Maxing hunt. Re-checks the tracker Sheet, finds, verifies and scores new opportunities, and emails a digest if something needs the user. Use for "run my hunt", "find me new opportunities", or a scheduled hunt run.
argument-hint: "[optional: one category, e.g. hackathons]"
---

# Run the hunt

1. Read the rules in `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/SKILL.md`.
2. Follow its **Hunt** section: `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/hunting.md`, then `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/digest.md`.

No tracker in the user's Drive yet? Stop and suggest `/opportunity-maxing:setup`.

If the user named a category, search only that one (still re-check every row):

$ARGUMENTS

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this plugin instead. It has the same rules and files.
