# backlog.list --rejected — Show Archived Items with Rejection Reasons

> **Status:** Backlog
> **Created:** 2026-04-08
> **Priority:** medium

## Overview

Extend `backlog.list` with a `--rejected` flag to show items in `specs/backlog/rejected/` along with their rejection reasons.

## Problem Statement

Items in `specs/backlog/rejected/` are currently invisible to the standard list command. There is no way to review past decisions or audit what was rejected and why without manually browsing the directory.

## Proposed Solution

<!-- High-level description of the solution or feature. -->

## Acceptance Criteria

- [ ] `backlog.list --rejected` shows items from `specs/backlog/rejected/`
- [ ] Output includes rejection reason for each item
- [ ] Default `backlog.list` (no flag) continues to show only active backlog items

## Notes

<!-- Any open questions, dependencies, or considerations. -->
