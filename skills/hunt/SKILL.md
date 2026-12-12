---
description: Run the user's Opportunity Maxing hunt. Re-checks tracked rows, searches the ticked categories, verifies and scores new opportunities in the tracker Sheet, and emails a digest if something needs them. Use for "run my hunt", "find me new opportunities", or a scheduled hunt run.
argument-hint: "[optional: one category, e.g. hackathons]"
---

# Opportunity Maxing: hunt

Read `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/SKILL.md` for the rules that apply in every mode, then follow its **Hunt** section:

1. `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/hunting.md`, top to bottom.
2. `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/digest.md` for the email.

If no `Opportunity Maxing Tracker` sheet exists in the user's Drive, stop and tell them to run `/opportunity-maxing:setup` first.

Use the `opportunity-maxing:opportunity-scout` and `opportunity-maxing:opportunity-verifier` subagents for searching and verifying, as `SKILL.md` → Helpers describes. Only you write to Google files.

If the user named a category, search only that one this run (still re-check every existing row):

$ARGUMENTS

Finish with a one-paragraph summary: categories searched, new rows, closed rows, tracked deadlines in the next 7 days, and whether the digest was sent.

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this same plugin instead: it has the same rules and reference files.
