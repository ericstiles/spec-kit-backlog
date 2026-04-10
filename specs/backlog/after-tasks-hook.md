# after_tasks Hook — Prompt to Add Newly Discovered Scope Items to the Backlog

> **Status:** Backlog
> **Created:** 2026-04-08
> **Priority:** medium

## Overview

A hook that fires after `speckit.tasks` completes and prompts the user to add any newly discovered scope items to the backlog.

## Problem Statement

When working through a tasks file, new scope items are often discovered mid-session. Without a prompt, these get forgotten or lost. An `after_tasks` hook would surface them at the right moment.

## Proposed Solution

<!-- High-level description of the solution or feature. -->

## Acceptance Criteria

- [ ] Hook fires after `speckit.tasks` completes
- [ ] User is prompted to review and add any newly discovered items to the backlog
- [ ] Items can be added directly from the prompt without leaving the workflow

## Notes

<!-- Any open questions, dependencies, or considerations. -->
