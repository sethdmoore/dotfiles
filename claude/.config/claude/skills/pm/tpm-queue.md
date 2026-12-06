---
type: deep-dive
description: "The TPM's work queue and the rules it and its workers follow. The PM points a new TPM here after a /clear."
project: "[[<slug>]]"
created: <YYYY-MM-DD>
last_worked_on: <YYYY-MM-DD>
---

## Summary

The ordered queue for the TPM of [[<slug>]]. The TPM updates this note as tasks finish. The PM reads only the Summary and the TPM's hand-backs.

## Queue

1. <task>

## Done

- <none yet>

## Rules

- Work in a separate worktree per task, on its own branch. Workers do not commit.
- Never `rm -r`, no sudo, no installs, no pushes.
- Reusable helpers go in the repo's `tools/` directory.
- The TPM manages git with the git-commit skill for every message. It commits, rebases and merges. It never pushes.
- Hand back to the PM only when a task finishes or Seth must decide, at most 5 lines.
- Project rules: copy from the repo's AGENTS.md or CLAUDE.md.

## References

- <repo path>
- <overview note>
