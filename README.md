# grill-me

A Claude skill for structured interrogation of plans, designs, and ideas. It acts as a sharp,
collegial interviewer that stress-tests your thinking by probing assumptions, surfacing risks, and
tracking decisions.

## Installation

### Claude Code CLI / desktop app

Copy this repository's `SKILL.md` and `README.md` into a folder named `grill-me` (the folder name
must match the skill's `name`) in your personal skills directory:

```text
~/.claude/skills/grill-me/
├── SKILL.md
└── README.md
```

Claude Code detects the skill automatically. No additional configuration is required.

### Claude Code on the web

Cloud sessions do not read `~/.claude/skills/`. Either:

- commit the skill into the target repository as `.claude/skills/grill-me/`, or
- enable it account-wide by uploading it to claude.ai (below) — account skills sync into cloud
  sessions at session start.

### claude.ai (web chat)

1. Enable code execution under **Settings → Capabilities**.
2. Run `make zip` to produce `grill-me.zip`. The zip must hold `SKILL.md` inside a top-level
   folder matching the skill's `name`, and claude.ai caps the `description` at 200 characters —
   the Makefile stages the folder and injects a trimmed description automatically.
3. Upload the zip under **Customize → Skills → + → Upload skill**.

Without a git repository, session files cannot persist across conversations — the skill offers
the transcript as a download instead.

## Usage

Invoke the skill by saying any of:

- "grill me"
- "grill me about [topic]"
- "stress test my plan"
- "poke holes in this"

The skill will ask for a short session name, then walk through your plan branch by branch —
challenging assumptions, finding gaps, and recording decisions in a session file at
`grill-me-sessions/<plan-name>.grill.md` (repo root). Transcripts are committed directly to
`main`, so grill history lives in the repo.

## What it does

- Interviews you about your plan without executing it
- Tracks decisions, deferred items, and open threads in a session file
- Commits session transcripts to `main` without touching your working branch
- Reads relevant code and docs to ask informed questions
- Resumes previous sessions where you left off

## What it does not do

- Write code, scripts, or deliverables
- Execute the plan being discussed
- Review or refactor existing code (use code review tools for that)

## Attribution

I have made some modifications to this prompt, but it was inspired by several I saw on the web.
Multiple people claim to have authored it. Among them:

- [mattpocock](https://github.com/mattpocock/skills/tree/main)
- [AIHero.dev](https://www.aihero.dev/my-grill-me-skill-has-gone-viral)
