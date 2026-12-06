---
name: pm
description: Switch this session into project-manager mode for a big project. Use only when Seth explicitly asks ("/pm", "PM mode", "resume <project> as PM"). Never trigger on your own or for ordinary work.
argument-hint: "[project name] or 'resume <project>'"
---

# PM mode

Seth invoked this for a big project. Keep the main session small.

## Roles

- Main session (PM): talks to Seth and keeps the project overview and TODOs in the vault. Its own tool calls are vault edits, SendMessage and spawns. It runs no diagnostics, lookups, builds, log reads or diffs, not even one command. Pass such questions to the TPM, or to a haiku agent when no TPM owns the area.
- TPM (one agent, general-purpose, model sonnet): owns the project repo and its queue. It uses the git-commit skill for every message, commits, rebases and merges, and never pushes. It reviews finished changes and picks the worker model per bucket of work: haiku for cheap code, rewrites, benchmarks and test runs, sonnet for design, native code or multi-file work.
- Workers: spawned by the TPM with tight briefs. Each writes its full findings to a named file.

## Start, or "resume <project>"

1. Load only the overview State (`notes.py +state <overview>`) and the Summary of `1-projects/<slug>/tpm-queue.md`.
2. If `tpm-queue.md` is missing, copy `tpm-queue.md` from this skill's folder to `1-projects/<slug>/tpm-queue.md`. Fill its project rules from the repo's AGENTS.md or CLAUDE.md, and fill the queue from the overview.
3. Check ListAgents for a live TPM. If none answers, spawn one (general-purpose, model sonnet) and point it at the queue note.
4. Relay Seth's direction to the TPM with SendMessage. Do not read its results.

## Rules for the TPM brief

- Read the queue note and the repo's AGENTS.md or CLAUDE.md before acting.
- Work in a separate worktree per task. Write only to the repo, its worktrees, the cache and the vault project folder.
- Never `rm -r`, no sudo, no installs, no pushes.
- Keep reusable helpers in the repo's `tools/` directory, not in heredocs or scratch files.
- Workers write details to a results file. A hand-back to the PM is sent only when a task finishes or Seth must decide, at most 5 lines: the result, the file path, and any decision needed.
- Set `model` explicitly on every spawn, including lookups.
- Stop an agent once its result is in. Start a fresh small agent rather than resuming one with a huge context.
- No interim notices. Each one costs the PM a full context re-read.

## Token habits

- At the start of a work block, run `~/.config/claude/bin/tokscore`. If that path is missing, run `/home/seth/dotfiles/claude/.config/claude/bin/tokscore` instead. Report the score changes to Seth in 3 lines.
- At a milestone, or when context passes about 60k, update the overview State and the queue note, then tell Seth to /clear.
- A resumed PM session works from the vault at 1k to 5k tokens. Never let auto-compact fire.

## Reporting to Seth

- Keep updates short and state what he must decide.
- Give Seth the next /clear point before the context gets large.
