# Next Steps & Improvement Backlog

Tracks improvement ideas for the `spec-kit-backlog` extension, with status.

---

## Original 7 Recommendations

| # | Idea | Status |
|---|------|--------|
| 1 | Declare `speckit.specify` as a required command dependency in `extension.yml` | ✅ Done (`6b3cffd`) |
| 2 | Add `handoffs` block to `promote.md` for `speckit.clarify` and `speckit.plan` | ✅ Done (`bd092ee`) |
| 3 | Add `after_specify` hook to auto-clean the backlog file after promotion | ❌ Skipped — hooks fire on every `speckit.specify` call, not just those triggered from `promote`. No way to scope it. Current approach (Step 5 in promote) is correct. |
| 4 | Add `backlog.reject` command to archive dismissed items with a reason | ✅ Done (`d44c510`) |
| 5 | Add priority field (high/medium/low) to items; sort list by priority first | ✅ Done (`c8252fb`, `3dd11c6`) |
| 6 | Add `after_tasks` hook to prompt adding newly discovered items to the backlog | 🔲 Not implemented — low urgency, but valid UX improvement |
| 7 | Fix `extension.yml` description — still says "promote to spec folder" but promote now invokes `speckit.specify` | 🔲 Not done |

---

## New Recommendations

| # | Idea | Status |
|---|------|--------|
| 8 | `backlog.edit {slug}` — AI-assisted editing of an existing backlog item | 🔲 Not implemented |
| 9 | `backlog.show {slug}` — Display a single item's full content without opening the file | 🔲 Not implemented |
| 10 | `update-install.sh` auto-confirm — remove the `Continue? [y/N]` prompt per repo | 🔲 Not implemented |
| 11 | Version bump to `1.1.0` — extension has grown significantly from initial 3 commands | 🔲 Not done |
| 12 | Fix `extension.yml` description (same as #7 above) | 🔲 Not done |
| 13 | `backlog.list --rejected` — show archived/rejected items with their rejection reasons | 🔲 Not implemented |
| 14 | Update README — doesn't reflect `reject` command, priority, or updated `promote` behavior | 🔲 Not done |
