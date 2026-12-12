---
description: Show what is due in the user's Opportunity Maxing tracker. Reads the Sheet and answers in chat only, changing nothing.
argument-hint: "[days ahead, default 14]"
disable-model-invocation: true
---

# Opportunity Maxing: status

Read the `Opportunity Maxing Tracker` sheet in the user's Drive and answer in chat only. Change nothing: no Sheet edits, no emails, no Calendar events.

Window: the next $ARGUMENTS days (use 14 if empty).

Reply with:

1. **Due soon**: tracked rows (`Track? = Y` or Status `Preparing`) with a deadline or start-prep date inside the window, by date, with what is still missing.
2. **Overdue prep**: tracked rows whose start-prep date has passed.
3. **Best untracked**: the 3 best `Strong` rows nobody has tracked yet, with deadline and a one-line why.
4. One line linking the tracker.

Show dates in the home time zone from the Setup tab. If there is no tracker yet, say so and suggest `/opportunity-maxing:setup`.

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this same plugin instead: it has the same rules and reference files.
