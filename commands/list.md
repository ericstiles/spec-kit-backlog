---
description: "List all items currently in the spec backlog"
---

# Backlog: List Items

Show all spec items currently waiting in `specs/backlog/`, sorted by creation date (oldest first).

## Steps

Run the list script:

```bash
bash .specify/extensions/backlog/scripts/list.sh
```

The script will:
- Print each backlog item with its slug, title, created date, and overview
- Sort items oldest-first so the highest-priority aging items surface naturally
- Prompt next steps if the backlog is empty

## Next Steps

- To add a new item: `/speckit.backlog.add {name}`
- To promote an item: `/speckit.backlog.promote {slug}`
