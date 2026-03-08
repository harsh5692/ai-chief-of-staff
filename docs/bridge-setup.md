# Bridge Setup Q&A

This onboarding flow helps each user create a personalized AI Chief of Staff
without editing files manually.

Run:

```bash
./install.sh
```

The wizard asks focused questions in 8 steps.

## Step 1: Assistant Name

Choose:
- Sheru
- Sophie
- Custom name

This name is written into `~/.claude/CLAUDE.md`.

## Step 2: Identity and Work Context

Collects:
- Full name and first name
- Role and company
- Work/personal email
- Company URL
- One-line company description
- Company stage
- Core operating principle

## Step 3: Constraints and Personal Context

Collects:
- Family/partner context
- EA/assistant context
- Home-by time
- Earliest meeting time
- Additional hard constraints
- Themes and values

## Step 4: Communication Voice

Collects:
- Tone description
- Casual response example
- Professional response example
- Difficult/criticism response example

## Step 5: Preferences and Integrations

Collects:
- Currency
- Timezone
- Date format
- Default status for optional MCP integrations

## Step 6: Relationships Context

Optional:
- Top 3 leadership contacts (name, role, notes)
- One key board/stakeholder contact

## Step 7: Goals

Collects:
- Quarter label
- Top 3 goals and targets

Then writes a personalized `~/.claude/goals.yaml`.

## Step 8: Apply Setup

Writes:
- `~/.claude/CLAUDE.md` (personalized)
- `~/.claude/goals.yaml` (personalized)
- `~/.claude/my-tasks.yaml` (template, if missing)
- `~/.claude/schedules.yaml` (template, if missing)
- `~/.claude/commands/*.md` (template, if missing)
- `~/.claude/onboarding-profile.yaml` (Q&A snapshot)

If `~/.claude/CLAUDE.md` or `~/.claude/goals.yaml` already exists, the wizard
asks before overwriting.
