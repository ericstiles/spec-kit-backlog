# Next Steps

Pending improvements for the `spec-kit-backlog` extension.

---

| # | Idea | Notes |
|---|------|-------|
| 1 | `after_tasks` hook — prompt to add newly discovered scope items to the backlog | Fires after `speckit.tasks` completes |
| 2 | `backlog.edit {slug}` — AI-assisted editing of an existing backlog item | Reads current content, asks what to change, updates relevant sections |
| 3 | `backlog.show {slug}` — Display a single item's full content | Quick review without opening the file |
| 4 | `update-install.sh` auto-confirm — skip the `Continue? [y/N]` prompt | Reduces friction when updating multiple repos |
| 5 | Version bump to `1.1.0` | Extension has grown from 3 to 4 commands with priority, reject, and updated promote |
| 6 | `backlog.list --rejected` — show archived items with rejection reasons | Items in `specs/backlog/rejected/` are currently invisible |
| 7 | Update README | Missing `reject` command, priority field, and actual `promote` behavior |
