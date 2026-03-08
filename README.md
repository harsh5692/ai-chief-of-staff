# My AI Chief of Staff

I'm [Harsh Agrawal](https://www.linkedin.com/in/harsh5692/), CTO at Elevation Capital — previously Director of Engineering at Dream11. Over the past few months, I've been building something on Claude Code that has fundamentally changed how I work: an AI chief of staff that connects to every tool I use, knows my priorities and relationships, and operates as a genuine working partner throughout the day.

If you've been curious about how this works — here it is. This repo gives you the same foundation. Your context, your goals, your voice. Set up in under an hour.

---

## 📖 [Setup Guide → Get running in 45 minutes](docs/setup-guide.md)

> **New here? Start with the setup guide.**
> Step-by-step for Windows and macOS — no technical experience needed.
> Covers tool installation, connecting Gmail / Calendar / Slack / Granola, and the `/onboard` wizard that personalizes your assistant in 5 minutes.

---

## What It Does

Four pillars. One system.

### 1. Communicate
Triage your inbox across email, Slack, and messaging. Get draft responses written in your voice, prioritized by who matters most. From 90 minutes of morning inbox processing to about 5.

### 2. Learn
Morning briefings, meeting prep, market signals — all on demand. Before every meeting, Claude pulls context from every source: past emails, meeting notes, calendar history. You walk in prepared without doing the prep.

### 3. Deepen Relationships
A personal CRM that builds itself. Contacts tracked and auto-enriched across all channels. Staleness alerts when important relationships go quiet. Suggested outreach with context. You never forget to follow up.

### 4. Achieve Goals
Define your quarterly objectives. Every triage decision, scheduling recommendation, and task prioritization is filtered through what you said matters most. Claude tells you when your calendar doesn't match your goals.

---

## Quick Start

```bash
# 1. Clone
git clone https://github.com/harsh5692/ai-chief-of-staff
cd ai-chief-of-staff

# 2. Install
chmod +x install.sh
./install.sh

# 3. Personalize
claude
# Then type: /onboard

# 4. Try it
# Then type: /gm
```

First morning briefing in under an hour from clone.

See the full [Setup Guide](docs/setup-guide.md) for step-by-step instructions including Claude Desktop, tool connections, and Node.js / Python install.

---

## Features

### Morning Briefing (`/gm`)
Start every day knowing exactly what matters. Calendar, tasks, urgent messages, signals — before you open your inbox.

### Inbox Triage (`/triage`)
Scan all connected channels and get a prioritized list with draft responses.

| Tier | Action | Example |
|------|--------|---------|
| **Tier 1** | Respond NOW | Board member asking for input |
| **Tier 2** | Handle today | Customer escalation |
| **Tier 3** | FYI / archive | Newsletters, notifications |

### Task Management (`/my-tasks`)
Tasks with execution, not just tracking. Claude drafts the email, does the research, preps the document.

### Contact Enrichment (`/enrich`)
Auto-scans email, Slack, and calendar to build rich relationship profiles. Alerts you when contacts go stale. Suggests what to talk about.

### Goal-Aligned Everything
Your `goals.yaml` is the source of truth. Claude references it constantly — triaging email, proposing meetings, scoring tasks. It pushes back when your time allocation drifts from your stated priorities.

---

## What's Included

```
ai-chief-of-staff/
├── CLAUDE.md                    # Your AI operating system — filled in by /onboard
├── install.sh                   # One-command setup
├── goals.yaml                   # Quarterly objectives template
├── my-tasks.yaml                # Task tracking
├── schedules.yaml               # Automation schedules
├── contacts/
│   └── example-contact.md       # Contact file template
├── commands/
│   ├── gm.md                    # Morning briefing
│   ├── triage.md                # Inbox triage
│   ├── my-tasks.md              # Task management
│   ├── enrich.md                # Contact enrichment
│   └── onboard.md               # Personalization wizard
└── docs/
    ├── setup-guide.md           # Full setup walkthrough ← start here
    ├── mcp-servers.md           # MCP server reference
    └── customization.md         # Make it yours
```

---

## MCP Integrations

Connect tools in Claude Desktop — they're automatically available in Claude Code. Start with the essentials, add over time.

| Integration | Required? | What It Enables |
|-------------|-----------|-----------------|
| Gmail | **Yes** | Email triage, drafting, sending |
| Google Calendar | **Yes** | Scheduling, availability, meeting prep |
| Slack | Recommended | Slack triage, channel monitoring |
| Granola | Recommended | Meeting notes and transcript context |
| Notion | Optional | Notes, wikis, docs |
| WhatsApp | Optional | WhatsApp message triage |
| Attio / CRM | Coming soon | Relationship tracking |
| S&P CapIQ | Coming soon | Market data on demand |

See [docs/mcp-servers.md](docs/mcp-servers.md) for details.

---

## Customization

The `CLAUDE.md` file is the core. The `/onboard` wizard fills it in for you — but you can always refine it:

- **Who you are** and what you care about
- **How you write** so every draft sounds like you
- **Your goals** so Claude knows what matters
- **Your constraints** (mine: home by 5 PM for dinner)
- **Your relationships** and how to manage them

The longer you use it, the better it gets. Context compounds.

See [docs/customization.md](docs/customization.md) for the full guide.

---

## Philosophy

A few beliefs this system is built on:

1. **AI should push you, not just serve you.** A great chief of staff challenges priorities, says "no" to low-leverage work, and keeps you honest about where your time goes.

2. **Clarity beats comprehensiveness.** Fewer, clearer priorities. Explicit tradeoffs. Fast decisions with flagged assumptions.

3. **Systems compound.** Every interaction makes the system smarter. Contact notes get richer. Writing style gets more accurate. The longer you use it, the better it gets.

4. **Ship, don't polish.** Drafts should be send-ready. Outputs should be usable immediately. Bias toward closing loops.

---

## Contributing

This is early and evolving. If you build useful commands, improve the templates, or add MCP server guides — contributions are very welcome.

1. Fork the repo
2. Create a feature branch
3. Submit a pull request

Or open an issue with feedback or integration requests.

---

MIT License. See [LICENSE](LICENSE) for details.
