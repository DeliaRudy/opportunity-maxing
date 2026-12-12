# Opportunity Maxing

**Your own opportunity hunter, living in your Google Workspace.**

Tell it what you're looking for (jobs, scholarships, fellowships, hackathons, grants and more) and a little about yourself. It builds a tracker in your Google Drive, finds opportunities that fit you, checks each one on the official page, and emails you a short digest. You type **Y** next to the ones you want. It prepares; **you apply.**

---

## Quick start

Pick the way you use Claude. Each takes about two minutes.

### Claude.ai or the Claude desktop app

1. Turn on the **Google Drive** and **Gmail** connectors (and **Google Calendar** if you want deadlines in your calendar).
2. Add **Opportunity Maxing** from **Customize → Plugins**. Until it appears in the directory, download `opportunity-maxing-skill.zip` from the [latest release](https://github.com/DeliaRudy/opportunity-maxing/releases/latest) and upload it under **Settings → Capabilities → Skills**.
3. Say: **"Set up Opportunity Maxing."**

### Claude Code

1. Install the plugin:
   ```
   /plugin marketplace add DeliaRudy/opportunity-maxing
   /plugin install opportunity-maxing@opportunity-maxing
   ```
2. Check that Google Drive and Gmail show up under `/mcp`. If you sign in with your Claude account, the connectors you turned on at claude.ai appear there automatically.
3. Run `/opportunity-maxing:setup`.

### Any other AI (no install)

Copy the prompt in [`PROMPT.md`](PROMPT.md) into ChatGPT, Gemini or Claude with Google Drive connected, fill in the blanks, and send.

---

## Using it

Setup asks what you're hunting and about you (or reads your CV), builds your tracker, and runs a first hunt so you can see it working. After that, just talk to it:

| Say this | Or type this (Claude Code) | What happens |
|---|---|---|
| "Run my hunt" | `/opportunity-maxing:hunt` | Re-checks your tracker, finds new matches, emails you if something needs you |
| "What's due this week?" | `/opportunity-maxing:status` | Lists upcoming deadlines in chat. Changes nothing |
| "Help me apply to OPP-004" | `/opportunity-maxing:prep OPP-004` | Makes a Plan doc: checklist, dates, and which of your facts answer which question |
| "Add this: (link)" | `/opportunity-maxing:add (link)` | Checks the page and adds it to your tracker |
| "Set up Opportunity Maxing" | `/opportunity-maxing:setup` | Builds everything the first time |

If your Claude can run scheduled tasks, setup offers to run the hunt every few days for you.

### Your weekly routine

1. Open the tracker on your phone.
2. Type **Y** in **Track?** for anything you want to go for. Add notes in **My notes** ("need a referee", "skip, too far").
3. Fill in a bit more of **My Opportunity Profile** when you have five minutes. A fuller profile means better matches.

---

## What you get in Google Drive

```
Opportunity Maxing/
├── Opportunity Maxing Tracker    Sheet: one tab per kind of opportunity, plus Setup and Log
├── My Opportunity Profile        Doc: your background, goals and essay drafts
├── Applications/                 a Plan doc for each opportunity you track
└── Documents/                    your CV, transcripts and certificates
```

**Green columns are yours** (`Track?` and `My notes`). The hunter reads them on every run and never writes in them. Everything else it fills in, and you can correct it.

## Rules it always follows

- Never submits, pays, creates accounts or contacts anyone for you.
- Uses official pages only, and converts every deadline to your time zone.
- Never invents experience. Anything unknown stays `TBC`.
- Doesn't write your essays unless you ask.
- Skips scams, such as "scholarships" that charge a fee or promise a visa.
- Never asks for passport, ID or bank numbers.

## Privacy

Opportunity Maxing is a set of instructions for Claude: no server, no tracking, nothing sent to the author. When it runs, Claude searches the web and opens official opportunity pages, reads and writes files in your own Google Drive, sends the digest to your own email address, and adds Calendar events only if you turn that on. Searches include your fields and eligibility facts (such as an age band), never your name or contact details. Details in [`PRIVACY.md`](PRIVACY.md).

## Contributing

Ideas for sources, categories or regions are welcome as issues or pull requests. [`CONTRIBUTING.md`](CONTRIBUTING.md) explains how the plugin is put together and how to test changes.

## Licence

MIT © 2026 Ruvimbo Delia Hakata. Inspired by [Career-Ops](https://github.com/santifer/career-ops).
