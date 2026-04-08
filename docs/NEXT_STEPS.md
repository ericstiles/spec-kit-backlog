# Next Steps

Pending improvements for the `spec-kit-backlog` extension.

---

| # | Idea | Notes |
|---|------|-------|
| 6 | `after_tasks` hook — prompt to add newly discovered scope items to the backlog | Fires after `speckit.tasks` completes |
| 7 | Fix `extension.yml` description — still says "promote to spec folder" | Should reflect that `promote` invokes `speckit.specify` |
| 8 | `backlog.edit {slug}` — AI-assisted editing of an existing backlog item | Reads current content, asks what to change, updates relevant sections |
| 9 | `backlog.show {slug}` — Display a single item's full content | Quick review without opening the file |
| 10 | `update-install.sh` auto-confirm — skip the `Continue? [y/N]` prompt | Reduces friction when updating multiple repos |
| 11 | Version bump to `1.1.0` | Extension has grown from 3 to 4 commands with priority, reject, and updated promote |
| 13 | `backlog.list --rejected` — show archived items with rejection reasons | Items in `specs/backlog/rejected/` are currently invisible |
| 14 | Update README | Missing `reject` command, priority field, and actual `promote` behavior |
