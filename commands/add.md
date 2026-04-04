---
description: "Create a new item in the spec backlog"
---

# Backlog: Add Item

Create a new spec item in the project backlog. Backlog items are stored in `specs/backlog/` and represent future spec work that is not yet ready to be implemented.

## User Input

$ARGUMENTS

## Steps

### Step 1: Parse the Title

Extract the item title from `$ARGUMENTS`. If no title is provided, ask the user:

> What would you like to name this backlog item? (e.g. "user-authentication", "payment-flow")

Slugify the title for use as a filename:
- Lowercase all characters
- Replace spaces and underscores with hyphens
- Remove any characters that are not alphanumeric or hyphens
- Trim leading/trailing hyphens

Example: "User Authentication Flow" → `user-authentication-flow`

### Step 2: Ensure the Backlog Directory Exists

```bash
mkdir -p specs/backlog
```

### Step 3: Check for Conflicts

```bash
ls specs/backlog/
```

If a file named `{slug}.md` already exists in `specs/backlog/`, inform the user and stop:

> A backlog item named `{slug}` already exists at `specs/backlog/{slug}.md`. Choose a different name or edit the existing file.

### Step 4: Create the Backlog Item File

Create the file `specs/backlog/{slug}.md` with this template:

```markdown
# {Title}

> **Status:** Backlog
> **Created:** {today's date in YYYY-MM-DD}

## Overview

<!-- Describe what this spec item covers at a high level. -->

## Problem Statement

<!-- What problem does this solve? Why does it belong in the spec? -->

## Proposed Solution

<!-- High-level description of the solution or feature. -->

## Acceptance Criteria

- [ ] Criterion 1
- [ ] Criterion 2
- [ ] Criterion 3

## Notes

<!-- Any open questions, dependencies, or considerations. -->
```

Replace `{Title}` with the human-readable title derived from the user's input (un-slugified, properly capitalized).
Replace `{today's date}` with today's actual date.

### Step 5: Confirm

Report success to the user:

> ✅ Backlog item created: `specs/backlog/{slug}.md`
>
> Edit the file to fill in the details. When ready to promote it to the spec folder, run:
> `/speckit.backlog.promote {slug}`
