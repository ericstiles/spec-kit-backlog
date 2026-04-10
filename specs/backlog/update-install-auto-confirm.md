# update-install.sh Auto-Confirm — Skip the Continue? [y/N] Prompt

> **Status:** Backlog
> **Created:** 2026-04-08
> **Priority:** low

## Overview

Add an auto-confirm flag to `update-install.sh` to skip the interactive `Continue? [y/N]` prompt, reducing friction when updating the extension across multiple repos.

## Problem Statement

When running `update-install.sh` across several projects, the interactive confirmation prompt requires manual input for each one. This slows down batch updates and prevents the script from being used in automated contexts.

## Proposed Solution

<!-- High-level description of the solution or feature. -->

## Acceptance Criteria

- [ ] Script accepts a `-y` or `--yes` flag to skip the confirmation prompt
- [ ] Default behavior (without the flag) remains unchanged
- [ ] Help text documents the new flag

## Notes

<!-- Any open questions, dependencies, or considerations. -->
