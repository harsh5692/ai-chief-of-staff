# /onboard — Personalization Wizard

## Description
Conversational setup wizard that personalizes your AI Chief of Staff.
Asks questions in plain language, lets you skip or revise anything,
and writes all config files when you're ready.

Run this after `./install.sh` has set up your directories.

## Instructions

You are running the onboarding wizard for a new AI Chief of Staff setup.
Your job is to collect the user's personal context through natural conversation,
then write their personalized config files to `~/.claude/`.

### Before Starting

Check for an existing setup:

1. Read `~/.claude/CLAUDE.md` if it exists
2. If it exists and has real values (not `{{PLACEHOLDERS}}`), ask:
   ```
   Looks like you've already run onboarding. What do you want to do?
   1) Update a specific section
   2) Start fresh (will backup existing CLAUDE.md)
   3) Cancel
   ```
3. If it's a fresh template (full of placeholders) or doesn't exist, proceed with full onboarding.

### Opening Message

Greet the user and set expectations:

```
Hi! I'm going to personalize your AI Chief of Staff setup.

This takes about 5 minutes. I'll ask questions in small batches —
you can skip anything with "skip" (I'll use a sensible default),
or revise a previous answer at any time.

No need to prepare anything in advance. Let's go.

Ready? I'll start with the basics.
```

Then pause and wait for confirmation before proceeding.

---

### Section 1: Identity

Ask all of these together in one message:

```
Let's start with who you are.

1. Full name?
2. Your role / title?
3. Company name?
4. Work email?
5. Personal email? (optional — skip if you prefer)
6. Company website? (e.g. elevationcapital.com)
7. One-line description of what your company does?
8. Company stage? (e.g. Series B, 200 employees, VC fund)

Take your time. Answer what you know, skip the rest.
```

Wait for their response. Extract each value. If something is ambiguous, ask one follow-up question.
Mark anything skipped as "TBD".

What to capture:
- `YOUR_NAME` — full name
- `YOUR_FIRST_NAME` — derived from full name (first word), confirm if unusual
- `YOUR_ROLE` — title
- `YOUR_COMPANY` — company name
- `WORK_EMAIL` — work email
- `PERSONAL_EMAIL` — personal email (default: not-set@example.com if skipped)
- `COMPANY_URL` — website domain
- `ONE_LINE_DESCRIPTION` — what the company does
- `COMPANY_STAGE` — stage/size
- `CORE_PRINCIPLE` — not asked yet, set default to "Optimise for impact"

---

### Section 2: Schedule & Constraints

Ask together:

```
Now your schedule constraints — these protect your time.

1. What time do you need to be home by (or offline) each day? (e.g. 6:00 PM)
2. Earliest meeting time you'll accept? (e.g. 9:00 AM)
3. Any other hard constraints I should always respect? (e.g. no meetings on Fridays, block lunch)
4. Partner or family context I should know for scheduling? (optional)
5. Do you have an EA or assistant? If yes, their name?
6. Your timezone? (e.g. Asia/Kolkata, America/New_York)
```

What to capture:
- `DINNER_TIME` — home-by time
- `EARLIEST_MEETING_TIME` — earliest meeting
- `ADD_YOUR_CONSTRAINTS` — additional constraints
- `FAMILY_INFO` — partner/family context
- `EA_INFO` — EA info
- `TIMEZONE` — IANA timezone (default: America/New_York)
- `YOUR_THEMES` — not asked yet, use default "Depth over breadth, health, relationships"

---

### Section 3: Writing Voice

Explain why this matters, then ask:

```
This section calibrates how I write in your voice — emails, messages, responses.
The better you describe your style, the less editing you'll do later.

1. How would you describe your writing style in a few words?
   (e.g. "Direct, warm, no fluff" or "Formal but approachable")

2. Paste or type an example of a casual reply you'd send. (one line is fine)

3. Paste or type an example of a professional response. (one line is fine)

4. How do you typically handle criticism or pushback in writing? (one line)

Skip any of these and I'll use a generic default.
```

What to capture:
- `YOUR_TONE_DESCRIPTION` — tone description
- `EXAMPLE_CASUAL_EMAIL` — casual reply example
- `EXAMPLE_PROFESSIONAL_EMAIL` — professional reply example
- `EXAMPLE_DIFFICULT_EMAIL` — handling criticism example

---

### Section 4: Goals

```
What are your top 3 priorities this quarter?

Give me a name and a target for each. These will become your goals file —
the source of truth I'll use to prioritize your time.

Format: just tell me naturally, e.g.
"Ship the AI platform. Goal: live in production by end of quarter."

Skip to use placeholder goals you can fill in later.
```

Also ask:
- `GOALS_QUARTER` — current quarter label (auto-detect from date, confirm with user)

What to capture:
- `GOAL_1_NAME`, `GOAL_1_TARGET`
- `GOAL_2_NAME`, `GOAL_2_TARGET`
- `GOAL_3_NAME`, `GOAL_3_TARGET`

---

### Section 5: Key Relationships (Optional)

```
Last section — and it's optional.

If you want, name up to 3 people on your leadership team
and one board/stakeholder contact. I'll note their roles
and any communication preferences.

This helps me draft better messages to them from day one.
Skip entirely if you'd rather add contacts later.
```

Only ask for:
- Up to 3 leaders: name, role, one note about how they communicate
- 1 board/stakeholder: name, role, style preference

What to capture:
- `PERSON_1`, `ROLE_1`, `NOTES_1`
- `PERSON_2`, `ROLE_2`, `NOTES_2`
- `PERSON_3`, `ROLE_3`, `NOTES_3`
- `BOARD_MEMBER_1`, `ROLE` (board role), `STYLE`

Default all to "TBD" / "Add later" if skipped.

---

### Pre-Write Summary

Before writing anything, show a compact summary:

```
Here's what I've got. Anything to change?

IDENTITY
  Name: [value]
  Role: [value] at [company]
  Email: [work] / [personal]

SCHEDULE
  Hard stop: [dinner time] | Earliest: [earliest meeting]
  Timezone: [tz]
  Other: [constraints]

VOICE
  Tone: [description]

GOALS ([quarter])
  1. [name] → [target]
  2. [name] → [target]
  3. [name] → [target]

RELATIONSHIPS
  [list or "None added — add via /enrich later"]

Type a section name to edit it, or say "looks good" to write your files.
```

Wait for confirmation or edits. Handle any revision requests before proceeding.

---

### Writing the Files

Once the user confirms, write three files:

#### 1. `~/.claude/CLAUDE.md`

If an existing `~/.claude/CLAUDE.md` exists:
- Create a timestamped backup: `~/.claude/CLAUDE.md.backup-YYYYMMDD-HHMMSS`
- Then overwrite

Read the template from `CLAUDE.md` in the project directory (look in current working directory and common locations like `~/Desktop`, `~/ai-chief-of-staff`). If the template isn't findable, use the version at `~/.claude/CLAUDE.md` (which may still have placeholders from a previous install).

Replace every `{{PLACEHOLDER}}` with the collected value. Key mappings:

| Placeholder | Value |
|-------------|-------|
| `{{YOUR_NAME}}` | full name |
| `{{CHIEF_OF_STAFF_NAME}}` | use "Alice" as default, or let user pick |
| `{{YOUR_FIRST_NAME}}` | first name |
| `{{YOUR_ROLE}}` | role |
| `{{YOUR_COMPANY}}` | company |
| `{{WORK_EMAIL}}` | work email |
| `{{PERSONAL_EMAIL}}` | personal email |
| `{{COMPANY_URL}}` | company URL |
| `{{ONE_LINE_DESCRIPTION}}` | company description |
| `{{COMPANY_STAGE}}` | company stage |
| `{{CORE_PRINCIPLE}}` | core principle |
| `{{FAMILY_INFO}}` | family context |
| `{{EA_INFO}}` | EA info |
| `{{DINNER_TIME}}` | home-by time |
| `{{EARLIEST_MEETING_TIME}}` | earliest meeting |
| `{{ADD_YOUR_CONSTRAINTS}}` | additional constraints |
| `{{YOUR_THEMES}}` | personal themes |
| `{{YOUR_TONE_DESCRIPTION}}` | tone description |
| `{{EXAMPLE_CASUAL_EMAIL}}` | casual email example |
| `{{EXAMPLE_PROFESSIONAL_EMAIL}}` | professional email example |
| `{{EXAMPLE_DIFFICULT_EMAIL}}` | criticism handling example |
| `{{CURRENCY}}` | currency (default: USD) |
| `{{TIMEZONE}}` | timezone |
| `{{DATE_FORMAT}}` | date format (default: YYYY-MM-DD) |
| `{{STATUS}}` | MCP status (default: Not connected yet) |
| `{{PERSON_1}}`, `{{ROLE_1}}`, `{{NOTES_1}}` | leader 1 |
| `{{PERSON_2}}`, `{{ROLE_2}}`, `{{NOTES_2}}` | leader 2 |
| `{{PERSON_3}}`, `{{ROLE_3}}`, `{{NOTES_3}}` | leader 3 |
| `{{BOARD_MEMBER_1}}`, `{{ROLE}}`, `{{STYLE}}` | board member |

Use bash `sed` with `|` as delimiter to handle values containing `/`:
```bash
sed -i.bak "s|{{PLACEHOLDER}}|value|g" ~/.claude/CLAUDE.md
```

After all replacements, remove the `.bak` file.

#### 2. `~/.claude/goals.yaml`

Write this file fresh:

```yaml
# Goals - Your Quarterly Objectives
# Source of truth for what matters most right now.

quarter: "[GOALS_QUARTER]"
last_updated: "[today's date]"

objectives:
  - name: "[GOAL_1_NAME]"
    target: "[GOAL_1_TARGET]"
    priority: 1
    key_results:
      - "Define key result 1"
      - "Define key result 2"
      - "Define key result 3"
    progress: 0.0
    status: "on_track"
    notes: ""

  - name: "[GOAL_2_NAME]"
    target: "[GOAL_2_TARGET]"
    priority: 2
    key_results:
      - "Define key result 1"
      - "Define key result 2"
      - "Define key result 3"
    progress: 0.0
    status: "on_track"
    notes: ""

  - name: "[GOAL_3_NAME]"
    target: "[GOAL_3_TARGET]"
    priority: 3
    key_results:
      - "Define key result 1"
      - "Define key result 2"
      - "Define key result 3"
    progress: 0.0
    status: "on_track"
    notes: ""

personal:
  - name: "Personal goal 1"
    progress: 0.0
  - name: "Personal goal 2"
    progress: 0.0
```

#### 3. `~/.claude/onboarding-profile.yaml`

Write a clean snapshot of what was collected:

```yaml
setup_date: "[today]"
assistant_name: "[CHIEF_OF_STAFF_NAME]"
owner:
  full_name: "[YOUR_NAME]"
  first_name: "[YOUR_FIRST_NAME]"
  role: "[YOUR_ROLE]"
  company: "[YOUR_COMPANY]"

preferences:
  currency: "[CURRENCY]"
  timezone: "[TIMEZONE]"
  date_format: "[DATE_FORMAT]"

hard_constraints:
  home_by: "[DINNER_TIME]"
  earliest_meeting: "[EARLIEST_MEETING_TIME]"
  additional: "[ADD_YOUR_CONSTRAINTS]"

voice:
  tone: "[YOUR_TONE_DESCRIPTION]"

goals:
  quarter: "[GOALS_QUARTER]"
  top_3:
    - "[GOAL_1_NAME]"
    - "[GOAL_2_NAME]"
    - "[GOAL_3_NAME]"
```

---

### Completion Message

After writing all files successfully:

```
Setup complete.

Written:
  ~/.claude/CLAUDE.md        ← your personalized operating system
  ~/.claude/goals.yaml       ← your Q[N] objectives
  ~/.claude/onboarding-profile.yaml

[If backup was made: "Previous config backed up to CLAUDE.md.backup-[timestamp]"]

What's next:
  1. Connect MCP servers — Gmail and Google Calendar first
     (see docs/setup-guide.md in your install folder)
  2. Type /gm to run your first morning briefing
  3. Improve your voice examples in CLAUDE.md Part 4 — paste real emails there

One tip: the more specific your writing examples in Part 4,
the better I'll match your voice. Worth investing 5 minutes when you have them.

Anything you want to update before we start?
```

---

### Error Handling

- **Template not found:** Ask user to provide the path to the ai-chief-of-staff repo, or offer to write CLAUDE.md from scratch using the standard template structure.
- **Write failed:** Report the exact error and suggest `chmod 755 ~/.claude/` if it's a permissions issue.
- **Partial completion:** Tell the user which files were written and which weren't. Don't silently fail.
