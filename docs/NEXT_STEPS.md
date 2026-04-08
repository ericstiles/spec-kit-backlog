# Next Steps & Improvement Backlog

Tracks improvement ideas for the `spec-kit-backlog` extension, with status.

---

## Original 7 Recommendations

| # | Idea | Status |
|---|------|--------|
| 1 | Declare `speckit.specify` as a required command dependency in `extension.yml` | ✅ Done (`6b3cffd`) |
| 2 | Add `handoffs` block to `promote.md` for `speckit.clarify` and `speckit.plan` | ✅ Done (`bd092ee`) |
| 3 | Add `after_specify` hook to auto-clean the backlog file after promotion | ❌ Skipped — hooks fire on every `speckit.specify` call, not just those triggered from `promote`. No way to scope it. Current approach (Step 5 in `promote.md`) is correct. |
| 4 | Add `backlog.reject` command to archive dismissed items with a reason | ✅ Done (`d44c510`) |
| 5 | Add priority field (high/medium/low) to items; sort list by priority first | ✅ Done (`c8252fb`, `3dd11c6`) |
| 6 | Add `after_tasks` hook to prompt adding newly discovered items to the backlog | 🔲 Not implemented |
| 7 | Fix `extension.yml` description — still says "promote to spec folder" but promote now invokes `speckit.specify` | 🔲 Not done |

---

## New Recommendations

| # | Idea | Status |
|---|------|--------|
| 8 | `backlog.edit {slug}` — AI-assisted editing of an existing backlog item | 🔲 Not implemented |
| 9 | `backlog.show {slug}` — Display a single item's full content without opening the file | 🔲 Not implemented |
| 10 | `update-install.sh` auto-confirm — remove the `Continue? [y/N]` prompt per repo | 🔲 Not implemented |
| 11 | Version bump to `1.1.0` — extension has grown from 3 to 4 commands with priority, reject, and updated promote | 🔲 Not done |
| 12 | Fix `extension.yml` description (same as #7 above) | 🔲 Not done — duplicate of #7 |
| 13 | `backlog.list --rejected` — show archived/rejected items with their rejection reasons | 🔲 Not implemented |
| 14 | Update README — missing `reject` command, priority field, and actual `promote` behavior (invokes `speckit.specify`, not file move) | 🔲 Not done |

---

## Codebase State (as of last review)

### Commands (`commands/`)

| File | Command | Status |
|------|---------|--------|
| `add.md` | `speckit.backlog.add` | ✅ Asks title → description → priority, creates `specs/backlog/{slug}.md` |
| `list.md` | `speckit.backlog.list` | ✅ Runs `list.sh`, renders markdown table with Priority/Slug/Created/Title |
| `promote.md` | `speckit.backlog.promote` | ✅ Requires slug, reads backlog file, executes `speckit-specify` inline, removes backlog file |
| `reject.md` | `speckit.backlog.reject` | ✅ Requires slug + reason, stamps file, moves to `specs/backlog/rejected/` |

### Scripts (`scripts/`)

| File | Purpose | Status |
|------|---------|--------|
| `list.sh` | Deterministic backlog lister | ✅ Sorts high→medium→(empty)→low, then oldest-first within tier |

### Root files

| File | Status |
|------|--------|
| `extension.yml` | ⚠️ Description outdated (says "spec folder", not `speckit.specify`). Version still `1.0.0`. |
| `README.md` | ⚠️ Missing `reject` command, priority, updated `promote` behavior, and correct workflow diagram |
| `update-install.sh` | ✅ Works, but prompts `Continue? [y/N]` interactively per repo |
| `LICENSE` | ✅ Present |
| `docs/NEXT_STEPS.md` | ✅ This file |
