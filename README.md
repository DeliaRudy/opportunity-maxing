# Opportunity Maxing

**Your own opportunity hunter, living in your Google Workspace.**

Tell it what you're hunting (jobs, scholarships, fellowships, hackathons, competitions, accelerators, funded conferences, grants, courses, awards) and a little about yourself. It builds a tracker Sheet, a profile Doc and a Drive folder for you, then keeps finding opportunities, checking them on the official page, scoring how well they fit you, and emailing you a short digest. You mark what you want with a **Y**. It prepares; **you apply.**

It started as the tracker I use for my own hunt. This is the version anyone can set up.

---

## Three ways to use it

### 1. Prompt version (no code)

Open [`PROMPT.md`](PROMPT.md), copy the box into Claude, ChatGPT or Gemini (with Google Drive connected), fill in the blanks, send. That's it.

### 2. Claude Code plugin

Opportunity Maxing is a Claude Code plugin with its own marketplace. In Claude Code:

```
/plugin marketplace add DeliaRudy/opportunity-maxing
/plugin install opportunity-maxing@opportunity-maxing
```

Or from your shell:

```bash
claude plugin marketplace add DeliaRudy/opportunity-maxing
claude plugin install opportunity-maxing@opportunity-maxing
```

Then make sure Claude Code can reach Google Drive, Gmail and (optionally) Google Calendar. If you sign in to Claude Code with your Claude account, the connectors you switched on at claude.ai show up under `/mcp`; otherwise add a Google Workspace MCP server with `claude mcp add`. Then run:

```
/opportunity-maxing:setup
```

To update later: `/plugin marketplace update opportunity-maxing`.

#### Commands

| Command | What it does |
|---|---|
| `/opportunity-maxing:setup [what you're hunting, or paste your CV]` | Asks what you're hunting and about you, builds the Drive folder, Sheet and profile Doc, runs a first hunt, offers a schedule |
| `/opportunity-maxing:hunt [category]` | Re-checks what you have, searches the categories you ticked (or just one), scores fit, emails a digest if something needs you |
| `/opportunity-maxing:prep OPP-004` | Makes a Plan doc for one opportunity: checklist, dates, which of your facts answer which question |
| `/opportunity-maxing:add <link>` | Adds one opportunity you found yourself |
| `/opportunity-maxing:status [days]` | What's due in the next 14 days (or the days you give), in chat only. Changes nothing |

You don't have to use the commands. Say "run my hunt", "what's due this week?" or "help me apply to OPP-004" and Claude picks the right skill on its own.

#### What's inside the plugin

| Part | Name | What it does |
|---|---|---|
| Skill | `opportunity-maxing` | The core: modes, rules and the shared reference files. Claude loads it whenever you talk about finding or tracking opportunities |
| Skills | `setup`, `hunt`, `prep`, `add`, `status` | One slash command per mode. `hunt` can also be picked by Claude and by scheduled tasks; the others run only when you type them |
| Agent | `opportunity-scout` | Searches one category and returns candidates with official links. A hunt starts one per category, in parallel |
| Agent | `opportunity-verifier` | Opens one candidate's official page, checks deadline, eligibility and red flags, converts the deadline to your time zone and scores fit |

The agents only research. Only the main conversation writes to your Sheet, Docs, Calendar or Gmail, so every change happens where you can see it.

The plugin has no hooks or bundled MCP server on purpose: nothing needs to run on every tool call, and your Google access comes from the connectors you already trust rather than from a server this plugin ships.

#### Run it on a schedule

During setup, if your Claude can run scheduled tasks, it offers to run `/opportunity-maxing:hunt` every few days (the "Check every" value in your Setup tab). You can also set one up yourself with any scheduler that starts Claude Code with that prompt.

### 3. Claude.ai / Claude desktop

Once the plugin is listed in Anthropic's plugin directory, add it from **Customize → Plugins** on claude.ai. Until then, download `opportunity-maxing-skill.zip` from the [latest release](https://github.com/DeliaRudy/opportunity-maxing/releases/latest) (or build it with `./scripts/build-skill-zip.sh`) and upload it under Settings → Capabilities → Skills. Switch on the Google Drive, Gmail and Calendar connectors. Then say "set up Opportunity Maxing" or "run my hunt". The uploaded skill has every mode; the slash commands and helper agents are Claude Code only.

---

## What you get in Google Drive

```
Opportunity Maxing/
├── Opportunity Maxing Tracker   (Sheet)
│   ├── Start Here
│   ├── Setup                    ← what you're hunting, how often, where to email
│   ├── Opportunities            ← scholarships, fellowships, conferences, grants…
│   ├── Hackathons & Challenges
│   ├── Jobs
│   └── Log
├── My Opportunity Profile       (Doc you fill in over time)
├── Applications/                (a Plan doc per opportunity you track)
└── Documents/                   (CV, transcripts, certificates)
```

**Green columns are yours** (`Track?` and `My notes`). The hunter reads them every run and never writes in them.

Full layout: [`skills/opportunity-maxing/references/workspace-setup.md`](skills/opportunity-maxing/references/workspace-setup.md)

## Why Google Workspace

- It's where people already are: free, on every phone, nothing to install.
- A Sheet is the right shape for a tracker: filter by deadline, sort by fit, share with a mentor.
- Your data stays in your own Drive, not in a chat history or someone's app.
- It works with whichever AI you use, because the system is the files, not the chat.

## What it accesses

Opportunity Maxing is plain instructions for Claude: no server, no tracking, nothing sent to the author. When it runs, Claude:

- **searches the web and opens official opportunity pages** (search queries contain your fields, regions and eligibility facts such as an age band, never your name or contact details);
- **reads and writes files in your own Google Drive**: the `Opportunity Maxing` folder, the tracker Sheet, your profile Doc and Plan docs;
- **sends one digest email** through your Gmail, only to the address in your Setup tab;
- **adds Calendar events** for opportunities you track, only if you turn that on.

Google access comes from the connectors you have already set up in Claude. Full details in [`PRIVACY.md`](PRIVACY.md).

## Rules it follows

- Never submits, pays, creates accounts or contacts anyone for you.
- Official pages only; deadlines converted to your time zone.
- Never invents experience. Unknown stays `TBC`.
- Doesn't write your essays unless you ask.
- Skips scams (fees for "scholarships", guaranteed visas).
- Never asks for passport, ID or bank numbers.

## Repository layout

```
opportunity-maxing/
├── PROMPT.md                          prompt version
├── .claude-plugin/
│   ├── plugin.json                    plugin manifest
│   └── marketplace.json               lets people /plugin marketplace add this repo
├── skills/
│   ├── opportunity-maxing/            core skill (also the Claude.ai upload)
│   │   ├── SKILL.md                   modes and rules
│   │   ├── references/
│   │   │   ├── workspace-setup.md     folder, tabs, columns, doc, calendar
│   │   │   ├── hunting.md             how a hunt run works
│   │   │   └── digest.md              the email
│   │   └── templates/
│   │       └── profile-doc.md         "My Opportunity Profile"
│   ├── setup/SKILL.md                 /opportunity-maxing:setup
│   ├── hunt/SKILL.md                  /opportunity-maxing:hunt
│   ├── prep/SKILL.md                  /opportunity-maxing:prep
│   ├── add/SKILL.md                   /opportunity-maxing:add
│   └── status/SKILL.md                /opportunity-maxing:status
├── agents/
│   ├── opportunity-scout.md           searches one category
│   └── opportunity-verifier.md        checks one opportunity, scores fit
├── scripts/build-skill-zip.sh         builds the Claude.ai upload
└── .github/workflows/plugin.yml       validates the plugin, attaches the zip to releases
```

## Developing

```bash
claude plugin validate . --strict                               # plugin
claude plugin validate .claude-plugin/marketplace.json --strict # marketplace
claude --plugin-dir .                                           # try your local copy
```

Run `/reload-plugins` after editing a skill or agent. Bump `version` in `.claude-plugin/plugin.json` when you release, or installed copies won't update.

## Contributing

Ideas for sources, categories or regions are welcome as issues or pull requests. Keep the rules section intact.

## Licence

MIT © 2026 Ruvimbo Delia Hakata. Inspired by [Career-Ops](https://github.com/santifer/career-ops).
