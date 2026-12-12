---
description: Set up Opportunity Maxing for the first time. Asks what the user is hunting and about them, builds the Google Drive folder, tracker Sheet and profile Doc, runs a first hunt and offers a schedule.
argument-hint: "[what you're hunting, or paste your CV]"
disable-model-invocation: true
---

# Set up Opportunity Maxing

1. Read the rules in `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/SKILL.md`.
2. Follow its **Setup** section. It uses `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/workspace-setup.md` and `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/templates/profile-doc.md`.

Anything the user typed after the command is their answers or their CV. Ask only for what is still missing:

$ARGUMENTS

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this plugin instead. It has the same rules and files.
