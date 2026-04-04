---
description: "List all items currently in the spec backlog"
---

# Backlog: List Items

Show all spec items currently waiting in the backlog.

## User Input

$ARGUMENTS

## Steps

### Step 1: Check the Backlog Directory

```bash
ls specs/backlog/ 2>/dev/null
```

If the directory does not exist or is empty, inform the user:

> 📭 Your backlog is empty.
>
> Add an item with: `/speckit.backlog.add {name}`

Otherwise, continue.

### Step 2: Read Each Item's Metadata

For each `.md` file found in `specs/backlog/`, read its first 10 lines to extract:
- The title (first `#` heading)
- The created date (`**Created:**` line)
- Any overview text (content after `## Overview` up to the next heading)

### Step 3: Display the Backlog

Present a formatted summary table:

```
📋 Spec Backlog — {N} item(s)
─────────────────────────────────────────────
  {slug}
  Title:   {title}
  Created: {date}
  Overview: {first line of overview, or "(no overview yet)"}

  {slug}
  ...
─────────────────────────────────────────────
To promote an item: /speckit.backlog.promote {slug}
To add a new item:  /speckit.backlog.add {name}
```

List items sorted by created date, oldest first (so highest-priority items surface naturally at the top as the backlog ages).
