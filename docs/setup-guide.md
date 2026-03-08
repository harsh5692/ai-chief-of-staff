# Your AI Chief of Staff
### A Setup Guide for Leaders — Powered by Claude

---

> **What you're building**
> A personal AI assistant that knows who you are, how you work, and what you're optimizing for — connected to your email, calendar, meetings, and team tools.
>
> Not a chatbot in a browser tab. A working partner that lives on your machine, reads your context, and acts on your behalf.
>
> **Time required:** 45 minutes, once.
> **Technical experience needed:** None. Every step is written for someone who has never used a terminal.

---

## Before You Start

| You'll need | Details |
|-------------|---------|
| Claude Team or Max plan | Active account at [claude.ai](https://claude.ai) |
| Your laptop | Windows 11 or macOS 14+ |
| Admin access | Ability to install software |
| Google account | For Gmail and Calendar |
| Slack, Granola | Optional — connect what you use |

---

## How This Works

Three pieces, done once:

**1 · Claude Desktop** — the app where you connect your tools. Gmail, Calendar, Slack, Granola — each is one click to authorize. No code, no config files.

**2 · Claude Code** — the terminal interface where your assistant runs. Log in with the same account and all your connected tools are automatically available here too.

**3 · The Starter Kit** — a small set of files you download from GitHub. It contains the `/onboard` wizard, which sets up your personal assistant through a 5-minute conversation. You answer questions, it writes everything for you.

---

## Step 0 — Install Developer Tools

These two tools power the connections between Claude and your apps. Install them once — you won't need to interact with them again.

### Node.js

Node.js runs the integration layer between Claude and tools like Gmail, Slack, and Notion.

**On Windows:**
1. Go to [nodejs.org](https://nodejs.org)
2. Click the **LTS** button (left side — this is the stable version)
3. Run the downloaded installer, click through all defaults
4. When done, open a new Command Prompt, type `node -v` and press Enter
5. You should see a version number like `v22.x.x` — that means it worked

**On macOS:**
1. Open Terminal (⌘ Space → type "Terminal")
2. Install Homebrew first if you don't have it — paste this and press Enter:
   ```
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```
3. Then install Node.js:
   ```
   brew install node
   ```
4. Type `node -v` to confirm — you should see a version number

---

### Python

Python is used by some integrations (like Granola and future MCP servers) to process data locally.

**On Windows:**
1. Go to [python.org/downloads](https://python.org/downloads)
2. Click **Download Python 3.x.x** (the yellow button)
3. Run the installer — **important:** tick the box that says **"Add Python to PATH"** before clicking Install
4. Open a new Command Prompt, type `python --version` and press Enter
5. You should see `Python 3.x.x`

**On macOS:**
1. In Terminal, run:
   ```
   brew install python
   ```
2. Type `python3 --version` to confirm

> **macOS shortcut:** If you already installed Homebrew for Node.js, run `brew install node python` to get both at once.

---

## Part 1 — Set Up Claude Desktop and Connect Your Tools

### Install Claude Desktop

1. Go to [claude.ai/download](https://claude.ai/download)
2. Download the version for your OS — **Windows** or **macOS**
3. Run the installer, click through the defaults
4. Open Claude Desktop and sign in with your Claude account

### Connect Your Tools

In Claude Desktop, click the **gear icon (⚙)** in the top-right → **Settings** → **Connectors**.

For each tool you use, click **Connect** and follow the authorization prompts. It's the same "Allow access" flow as connecting any app to your Google account.

---

**Gmail**
Click **Connect** → sign in with Google → click **Allow**.
*Claude can now read, search, and draft emails on your behalf.*

---

**Google Calendar**
Click **Connect** → authorize with the same Google account.
*Claude can now check your schedule, find free time, and create events.*

---

**Slack**
Click **Connect** → sign in to your workspace → click **Allow**.
*Claude can now read channels and draft replies.*

> If your company manages Slack centrally, your IT admin may need to approve the Claude Slack app for your workspace before this step works.

---

**Granola** *(meeting notes)*
Granola must be installed and running on your machine first. Download it at [granola.ai](https://granola.ai) if you haven't already. Once it's running, return here and click **Connect Granola**.
*Claude can now pull up transcripts and notes by meeting name or date.*

---

> **✓ Quick check**
> In Claude Desktop, type: *"What's on my calendar tomorrow?"*
> If it returns your actual schedule, your integrations are live.

---

## Part 2 — Install Claude Code

Claude Code is where your assistant runs in its most capable form — it can use all the tools you just connected, read files on your machine, run multi-step tasks, and maintain context across a full working session.

### On Windows

1. Press **Windows key**, type `cmd`, right-click **Command Prompt** → **Run as administrator**
2. Paste this and press **Enter**:
   ```
   curl -fsSL https://claude.ai/install.cmd -o install.cmd && install.cmd && del install.cmd
   ```
3. If prompted to install **Git**, accept and click through the defaults
4. **Close** this window. Open a **fresh** Command Prompt
5. Type `claude` and press **Enter**

### On macOS

1. Press **⌘ Space**, type `Terminal`, open it
2. Paste this and press **Enter**:
   ```
   curl -fsSL https://claude.ai/install.sh | sh
   ```
3. Close Terminal when done, reopen it, then type `claude` and press **Enter**

### Log In

- A browser window opens automatically
- Sign in with **the same account** you used for Claude Desktop
- Click **Authorize** — return to the terminal
- You'll see a welcome prompt

**✓ Type `/mcp` and press Enter.** You should see Gmail, Google Calendar, Slack, and Granola listed. If they're there, you're ready for the next step.

---

## Part 3 — Download the Starter Kit and Run the Setup Wizard

The Starter Kit is a small collection of files that powers your assistant's capabilities. You download it once — all future updates flow through it automatically.

### Download the Starter Kit

**Option A — Git clone** (recommended):

In your terminal, paste this and press **Enter**:
```
git clone https://github.com/harsh5692/ai-chief-of-staff ~/ai-chief-of-staff
```

**Option B — Download as a ZIP:**

1. Go to the repo URL above in your browser
2. Click **Code** → **Download ZIP**
3. Extract the ZIP to your Desktop or Documents folder

### Navigate to the Folder

**Windows:**
```
cd %USERPROFILE%\ai-chief-of-staff
```

**macOS:**
```
cd ~/ai-chief-of-staff
```

### Install the Starter Kit

Before running the wizard, run the install script from inside the folder:

**Windows** (PowerShell):
```
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
.\install.ps1
```

> The first line is a one-time permission grant that allows PowerShell scripts to run on your machine. You only need to do this once.

**macOS:**
```
chmod +x install.sh && ./install.sh
```

This copies the files to where Claude Code expects them (`~/.claude/`). You only need to do this once.

### Run the Setup Wizard

Type `claude` and press **Enter**, then type:

```
/onboard
```

The wizard walks through everything in plain conversation — no forms, no file editing. About 5 minutes.

---

**What the wizard covers:**

| Topic | What you'll answer |
|-------|-------------------|
| Identity | Your name, role, company, emails |
| Schedule | When you're offline, earliest meeting, non-negotiables |
| Voice | How you write — paste a line or two from real emails |
| Priorities | Your top 3 goals this quarter |
| Key people | Up to 3 leaders and a board contact (optional) |

The wizard shows you a summary before writing anything. Edit any section, then say *"looks good"* — it writes your configuration files automatically.

---

> **Tip on voice:** When the wizard asks how you write, go to your Sent Mail and paste one casual reply and one more formal email. That single step makes the biggest difference in how accurately Claude matches your style from day one.

---

## Part 4 — Your First Session

Open a terminal, navigate to your `ai-chief-of-staff` folder, and type `claude`. Then try these:

**Triage your inbox**
> *"Read my last 20 unread emails. Triage them — what needs a reply today, what's FYI, what can be ignored."*

**Draft a reply**
> *"Draft a reply to [person]'s email. Keep it under 5 lines. Close with just my first name."*

**Check your day**
> *"What's on my calendar today? Any back-to-backs or conflicts I should know about?"*

**Schedule something**
> *"Find a 30-minute slot this week to meet with [name]. Check my calendar and propose two specific times."*

**Meeting prep**
> *"I have a call with [name] in an hour. Pull any recent emails between us and give me three talking points."*

**End-of-week review**
> *"Look at my calendar this week. What meetings don't align with my stated priorities? What should I decline or delegate?"*

---

> **To update your setup later** — tell your assistant directly: *"Update my hard stop time to 5:30 PM"* or *"Add Priya as a key contact — she's our CFO and prefers concise communication."* No file editing needed. Or run `/onboard` again to update a full section.

---

## Quick Reference

| What you want to do | How |
|--------------------|-----|
| Start your assistant | Terminal → `cd ~/ai-chief-of-staff` → `claude` |
| Check connected tools | Inside Claude Code → `/mcp` |
| Add or remove integrations | Claude Desktop → Settings → Connectors |
| Re-run setup wizard | Inside Claude Code → `/onboard` |
| Get help | Inside Claude Code → `/help` |

---

## What's Coming Next

New integrations follow the same pattern: connect in Claude Desktop, available immediately in Claude Code. No reinstallation.

| Integration | What it will unlock |
|-------------|-------------------|
| **Notion** | Read and update your notes, wikis, and docs |
| **WhatsApp** | Triage and draft WhatsApp messages |
| **Attio / CRM** | Relationship tracking and follow-up management |
| **S&P CapIQ** | Company research and market data on demand |

This guide is updated as each integration is validated and ready.

---

*Built on [Claude](https://claude.ai) by Anthropic · Guide v1.2 · March 2026*
