# Agent rules

- Read PROJECT.md, CHECKS.md and STATE.md before touching code.
- Touch only the files the task needs.
- Work one verified increment at a time.
- After each increment: run ./checks.sh, update STATE.md, commit. The control plane runs the independent evaluator; do not claim a verdict yourself.
- Never mark a check passing without evidence.
- Never merge to the default branch, publish, spend, or touch paths outside the worktree without a decision.
- If blocked: record the blocker in STATE.md `Blockers:` and stop; the controller pauses the session. Put non-blocking questions in DECISIONS.md and list them under STATE.md `Decisions needed:`.
- Keep the worktree clean enough to resume.
