---
name: changelog-update
description: Update CHANGELOG.md following Keep a Changelog format
user-invocable: true
---

# Changelog: Update

Update `CHANGELOG.md` following the [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format.

## User Input

$ARGUMENTS

Accepted argument forms:
- `add <type> "<description>"` — add an entry to `[Unreleased]`
- `release <version>` — cut a release by moving `[Unreleased]` to a versioned section
- (no arguments) — interactive mode: ask what to do

---

## Steps

### Step 1: Read the current CHANGELOG.md

Read `CHANGELOG.md` to understand the current state: what's in `[Unreleased]`, the latest version, and the comparison links at the bottom.

If `CHANGELOG.md` does not exist, create it using this template:

```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

[Unreleased]: https://github.com/OWNER/REPO/compare/HEAD...HEAD
```

Then ask the user to update the comparison link with their actual repo URL before continuing.

---

### Step 2: Determine the action

**If `$ARGUMENTS` starts with `add`:**
- Extract the change type and description from the arguments
- Jump to Step 3a

**If `$ARGUMENTS` starts with `release`:**
- Extract the version number from the arguments
- Jump to Step 3b

**If `$ARGUMENTS` is empty:**
Ask the user:

> What would you like to do?
> 1. Add an entry to [Unreleased]
> 2. Cut a release (move [Unreleased] to a versioned section)

---

### Step 3a: Add an entry to [Unreleased]

**Valid change types** (from Keep a Changelog spec):

| Type | Use for |
|------|---------|
| `Added` | New features |
| `Changed` | Changes to existing functionality |
| `Deprecated` | Features marked for future removal |
| `Removed` | Features removed in this release |
| `Fixed` | Bug fixes |
| `Security` | Security vulnerability fixes |

If the type was not provided or is not in the list above, ask:

> What type of change is this? (Added / Changed / Deprecated / Removed / Fixed / Security)

Once you have the type and description:

1. Find the `## [Unreleased]` section in `CHANGELOG.md`
2. Find or create the `### {Type}` subsection under `[Unreleased]`
3. Add the description as a new bullet: `- {description}`
4. Preserve all existing content

**Ordering**: If multiple type subsections exist under `[Unreleased]`, maintain this order:
`Added → Changed → Deprecated → Removed → Fixed → Security`

---

### Step 3b: Cut a release

You need a version number (e.g. `1.1.0`). If not provided in arguments, ask:

> What version number is this release? (e.g. 1.1.0)

Once you have the version:

1. Verify `[Unreleased]` has content. If it is empty, warn the user:
   > ⚠️ [Unreleased] is empty. There is nothing to release. Add entries first with `/changelog-update add`.

2. Replace `## [Unreleased]` with two sections:
   ```markdown
   ## [Unreleased]

   ---

   ## [{version}] - {today's date in YYYY-MM-DD}
   ```
   Moving all content from the old `[Unreleased]` into the new versioned section.

3. Update the comparison links at the bottom of the file:
   - Add a new `[{version}]` link pointing to the diff between the previous version and this one
   - Update the `[Unreleased]` link to compare from this version to HEAD

   Example (if previous version was `1.0.0`, new version is `1.1.0`):
   ```markdown
   [Unreleased]: https://github.com/OWNER/REPO/compare/v1.1.0...HEAD
   [1.1.0]: https://github.com/OWNER/REPO/compare/v1.0.0...v1.1.0
   [1.0.0]: https://github.com/OWNER/REPO/compare/v0.1.0...v1.0.0
   ```

4. Remind the user to:
   - Update `extension.yml` version field to match
   - Create and push the git tag: `git tag v{version} && git push origin v{version}`

---

### Step 4: Confirm

Report what was changed:

> ✅ CHANGELOG.md updated.
>
> - Added under `[Unreleased] > ### {Type}`: "{description}"

or for a release:

> ✅ CHANGELOG.md updated.
>
> - `[Unreleased]` content moved to `[{version}] - {date}`
> - Comparison links updated
>
> Next steps:
> - Update `extension.yml` version to `{version}`
> - `git tag v{version} && git push origin v{version}`
