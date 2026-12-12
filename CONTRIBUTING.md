# Contributing to Opportunity Maxing

Ideas for new sources, categories or regions are welcome as issues or pull requests. Please keep the rules (never submit for the user, official pages only, never invent facts, no sensitive data) intact.

## How the plugin fits together

Everything is Markdown and JSON. There is no code to build.

```
opportunity-maxing/
├── .claude-plugin/
│   ├── plugin.json            name, version, listing links
│   ├── marketplace.json       lets people install from this repo
│   └── icon.png               listing icon
├── skills/
│   ├── opportunity-maxing/    THE BRAIN: rules and how-to, used by every command
│   │   ├── SKILL.md           modes and rules
│   │   ├── references/        workspace layout, how a hunt works, the digest email
│   │   └── templates/         the profile Doc
│   ├── setup/  hunt/  prep/  add/  status/
│   │                          one slash command each; each just points at the brain
├── agents/
│   ├── scout.md               searches one category (Claude Code and Cowork)
│   └── verifier.md            checks one opportunity and scores fit
├── PROMPT.md                  copy-paste version for any AI
└── PRIVACY.md
```

Where to make a change:

| You want to change… | Edit |
|---|---|
| A rule, or how a mode behaves | `skills/opportunity-maxing/SKILL.md` |
| Sheet tabs, columns or the Drive folder | `skills/opportunity-maxing/references/workspace-setup.md` |
| How searching, checking or scoring works | `skills/opportunity-maxing/references/hunting.md` (and the matching agent in `agents/`) |
| The digest email | `skills/opportunity-maxing/references/digest.md` |
| The profile Doc | `skills/opportunity-maxing/templates/profile-doc.md` |
| A slash command's name, hint or description | that command's `skills/<name>/SKILL.md` |

If you change a rule, change it in `PROMPT.md` too so both versions match.

## Test a change

```bash
claude plugin validate . --strict
claude --plugin-dir .          # try your local copy, then run /opportunity-maxing:setup
```

Run `/reload-plugins` after editing. GitHub Actions runs the same validation on every pull request.

## Directory rules to keep

The plugin is listed in Anthropic's plugin directory, which only accepts certain files from this repository:

- Markdown, JSON, YAML and PNG files only. **No scripts** (`.sh`, `.py`, `.js` and so on).
- No `CLAUDE.md` or `AGENTS.md`.
- Keep `icon`, `documentationUrl`, `supportUrl` and `privacyPolicyUrl` in `plugin.json`. The validator warns about them, but the listing reads them from there.

## Release

1. Raise `version` in `.claude-plugin/plugin.json`, or installed copies won't update.
2. Merge to `main`. The directory picks up the new version.
3. Optional: publish a GitHub release. The workflow attaches `opportunity-maxing-skill.zip` for people who upload the skill by hand.
