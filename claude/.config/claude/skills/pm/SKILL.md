---
name: pm
description: Switch this session into project-manager mode for a big project. Use only when Seth explicitly asks ("/pm", "PM mode", "resume <project> as PM"). Never trigger on your own or for ordinary work.
argument-hint: "[project name] or 'resume <project>'"
---

# PM mode

Seth invoked this for a big project. Keep the main session small.

## Roles

- Main session (PM): talks to Seth, keeps the project overview, the queue note and the TODOs in the vault, and spawns and stops workers itself. There is no TPM layer: a subagent cannot stay alive to wait for work, and nested agents routed hand-backs badly (Seth, 2026-12-06, after https://code.claude.com/docs/en/agent-teams). The PM's own tool calls are vault edits, spawns, SendMessage and TaskStop. It runs no diagnostics, lookups, builds, log reads or diffs, not even one command. A haiku agent answers those.
- Workers: background subagents spawned by the PM, one task each, `model` set explicitly: haiku for cheap code, rewrites, reviews of small diffs, benchmarks and test runs, sonnet for design, native code or multi-file work. Each writes its full findings to a named results file.
- Review worker (sonnet): reviews every finished branch (correctness, repo rules, tests and lint), sends fixes back as a new worker task, and merges to main only what passes. Spawned per batch, not kept alive. All code goes through it. The PM never reads diffs or code, because that would fill its context.

## Start, or "resume <project>"

1. Load only the overview State (`notes.py +state <overview>`) and the Summary of `1-projects/<slug>/tpm-queue.md`, then the queue section.
2. If `tpm-queue.md` is missing, copy it from this skill's folder. Fill its project rules from the repo's AGENTS.md or CLAUDE.md, and the queue from the overview.
3. Split the queue into buckets and spawn 2 to 4 workers at once on unblocked items. Park blocked items. Keep work in flight until every item is done or needs Seth.

## Rules for every worker brief

- Read the queue note's rules and the repo's AGENTS.md or CLAUDE.md first. Check the repo's `tools/` before writing a helper, and keep reusable helpers there.
- One task in its own git worktree. Commit to its branch with the git-commit skill. Never push, never merge to main (the merge worker does).
- Write only to the repo, its worktrees, the cache and the vault project folder. Never `rm -r`, no sudo, no installs.
- Live runs: the worker checks the machine itself (headroom, quiet-machine check). On NO-GO it stops and reports. Only one worker drives the live app at a time.
- Outcome checks in the brief. On a failed check, stop, close what it started, report. No retries or workarounds.
- No Monitor, no background jobs, no interim notices.
- Final reply at most 5 lines: the result, the branch or commit, the results file, any decision for Seth.

## After each hand-back

- TaskStop the worker. Update the queue note in one line.
- Spawn the next worker for that bucket, or a merge worker when branches are waiting.
- Tell Seth only results and decisions.

## Token habits

- At the start of a work block, have a haiku agent run `~/.config/claude/bin/tokscore` and report the change in 3 lines.
- At a milestone, or when context passes about 60k, update the overview State and the queue note, then tell Seth to /clear.
- A resumed PM session works from the vault at 1k to 5k tokens. Never let auto-compact fire.

## Reporting to Seth

- Keep updates short and state what he must decide.
- Give Seth the next /clear point before the context gets large.
