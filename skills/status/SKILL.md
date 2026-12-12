---
description: Show what's due in the user's Opportunity Maxing tracker. Reads the Sheet and answers in chat only, changing nothing.
argument-hint: "[days ahead, default 14]"
disable-model-invocation: true
---

# What's due

Read the `Opportunity Maxing Tracker` sheet and answer in chat only. Change nothing.

Look $ARGUMENTS days ahead (14 if empty), in the home time zone from the Setup tab. Reply with:

1. **Due soon**: tracked rows with a deadline or start-prep date in that window, by date, and what's still missing.
2. **Overdue prep**: tracked rows whose start-prep date has passed.
3. **Best untracked**: the 3 best `Strong` rows nobody has tracked yet.
4. A link to the tracker.

No tracker yet? Suggest `/opportunity-maxing:setup`.
