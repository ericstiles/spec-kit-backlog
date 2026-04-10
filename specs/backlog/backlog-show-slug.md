# backlog.show {slug} — Display a Single Item's Full Content

> **Status:** Backlog
> **Created:** 2026-04-08
> **Priority:** medium

## Overview

A command to display the full content of a single backlog item for quick review without opening the file.

## Problem Statement

The `backlog.list` command only shows a summary table. To read the full content of an item, users must open the file manually. A `backlog.show` command would allow quick review inline.

## Proposed Solution

<!-- High-level description of the solution or feature. -->

## Acceptance Criteria

- [ ] Command reads and renders `specs/backlog/{slug}.md`
- [ ] Output is formatted for easy reading in the terminal/chat
- [ ] Gracefully handles missing slugs with a helpful error

## Notes

<!-- Any open questions, dependencies, or considerations. -->
