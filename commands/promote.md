---
description: "Promote a backlog item to the spec folder"
---

# Backlog: Promote Item

Move a spec item from `spec/backlog/` to `spec/`, marking it as ready for implementation.

## User Input

$ARGUMENTS

## Steps

### Step 1: Discover the Target Item

If `$ARGUMENTS` is provided, use it as the item slug (filename without `.md`).

If `$ARGUMENTS` is empty, list available backlog items:

```bash
ls spec/backlog/
```

Then ask the user:

> Which backlog item would you like to promote? (Enter the filename without `.md`)
>
> Available items:
> {list output from above}

### Step 2: Verify the Source File Exists

Check that `spec/backlog/{slug}.md` exists:

```bash
ls spec/backlog/{slug}.md
```

If the file does not exist, stop and inform the user:

> ❌ No backlog item found at `spec/backlog/{slug}.md`.
>
> Use `/speckit.backlog.list` to see available items, or `/speckit.backlog.add {name}` to create a new one.

### Step 3: Check for Target Conflicts

```bash
ls spec/{slug}.md
```

If `spec/{slug}.md` already exists, warn the user and ask how to proceed:

> ⚠️ A spec file already exists at `spec/{slug}.md`.
>
> Options:
> 1. Overwrite the existing spec file
> 2. Keep both (rename the backlog version — you will be prompted for a new name)
> 3. Cancel

Respect the user's choice before continuing.

### Step 4: Update the File Status

Read the contents of `spec/backlog/{slug}.md`. Find the line:

```
> **Status:** Backlog
```

Replace it with:

```
> **Status:** Active
> **Promoted:** {today's date in YYYY-MM-DD}
```

Write the updated contents back to `spec/backlog/{slug}.md` before moving it.

### Step 5: Move the File

```bash
mv spec/backlog/{slug}.md spec/{slug}.md
```

### Step 6: Clean Up Empty Backlog Directory (Optional)

```bash
ls spec/backlog/
```

If `spec/backlog/` is now empty, ask the user if they want to remove it:

> The backlog directory is now empty. Remove `spec/backlog/`? (y/N)

If yes:

```bash
rmdir spec/backlog/
```

### Step 7: Confirm

Report success to the user:

> ✅ Promoted: `spec/backlog/{slug}.md` → `spec/{slug}.md`
>
> The spec item is now active. You can run `/speckit.tasks` to generate implementation tasks from it.
