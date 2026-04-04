---
description: "Promote a backlog item to the spec folder"
---

# Backlog: Promote Item

Move a spec item from `specs/backlog/` to `specs/`, marking it as ready for implementation.

## User Input

$ARGUMENTS

## Steps

### Step 1: Discover the Target Item

If `$ARGUMENTS` is provided, use it as the item slug (filename without `.md`).

If `$ARGUMENTS` is empty, list available backlog items:

```bash
ls specs/backlog/
```

Then ask the user:

> Which backlog item would you like to promote? (Enter the filename without `.md`)
>
> Available items:
> {list output from above}

### Step 2: Verify the Source File Exists

Check that `specs/backlog/{slug}.md` exists:

```bash
ls specs/backlog/{slug}.md
```

If the file does not exist, stop and inform the user:

> ❌ No backlog item found at `specs/backlog/{slug}.md`.
>
> Use `/speckit.backlog.list` to see available items, or `/speckit.backlog.add {name}` to create a new one.

### Step 3: Check for Target Conflicts

```bash
ls specs/{slug}.md
```

If `specs/{slug}.md` already exists, warn the user and ask how to proceed:

> ⚠️ A spec file already exists at `specs/{slug}.md`.
>
> Options:
> 1. Overwrite the existing spec file
> 2. Keep both (rename the backlog version — you will be prompted for a new name)
> 3. Cancel

Respect the user's choice before continuing.

### Step 4: Update the File Status

Read the contents of `specs/backlog/{slug}.md`. Find the line:

```
> **Status:** Backlog
```

Replace it with:

```
> **Status:** Active
> **Promoted:** {today's date in YYYY-MM-DD}
```

Write the updated contents back to `specs/backlog/{slug}.md` before moving it.

### Step 5: Move the File

```bash
mv specs/backlog/{slug}.md specs/{slug}.md
```

### Step 6: Clean Up Empty Backlog Directory (Optional)

```bash
ls specs/backlog/
```

If `specs/backlog/` is now empty, ask the user if they want to remove it:

> The backlog directory is now empty. Remove `specs/backlog/`? (y/N)

If yes:

```bash
rmdir specs/backlog/
```

### Step 7: Confirm

Report success to the user:

> ✅ Promoted: `specs/backlog/{slug}.md` → `specs/{slug}.md`
>
> The spec item is now active. You can run `/speckit.tasks` to generate implementation tasks from it.
