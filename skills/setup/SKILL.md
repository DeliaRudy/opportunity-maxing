---
description: Set up Opportunity Maxing for the user. Asks what they are hunting and about them, builds the Google Drive folder, tracker Sheet and profile Doc, runs a first hunt and offers a schedule.
argument-hint: "[what you're hunting, or paste your CV]"
disable-model-invocation: true
---

# Opportunity Maxing: setup

Read `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/SKILL.md` for the rules that apply in every mode, then follow its **Setup** section exactly.

Use these files from the plugin:

- workspace layout: `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/workspace-setup.md`
- profile doc template: `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/templates/profile-doc.md`
- first hunt: `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/hunting.md` and `${CLAUDE_PLUGIN_ROOT}/skills/opportunity-maxing/references/digest.md`

If the user passed anything with the command, treat it as their answers or their CV and only ask for what is still missing:

$ARGUMENTS

If a plugin file path above doesn't open (some Claude apps don't expand plugin paths), use the `opportunity-maxing` skill from this same plugin instead: it has the same rules and reference files.
