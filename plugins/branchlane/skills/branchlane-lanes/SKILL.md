---
name: branchlane-lanes
description: Work on a coding task in a Branchlane lane, a branch and folder of its own that the person reviews in Branchlane. Use when the person asks for a lane, when several agents work in one repository, or when the current folder is under .branchlane/lanes.
---

# Work in a lane

A lane is one task on its own branch, in its own folder. The person reviews the result in
Branchlane and decides what lands. Every tool takes `path`: the folder you work in.

1. **Start.** If you are not in a lane's folder yet, call `lane_begin` with what the person asked
   for. Work only in the `worktree` it returns. If you are already in one, skip this.
2. **Look first.** Call `lane_status`. It names other work that touches the same files, with the
   lines, and any feedback to act on. Do not run `git status` in other worktrees for this.
3. **Work.** Commit as you like. Uncommitted work counts too. `lane_checkpoint` keeps a snapshot
   at a point you may want back.
4. **Check, then record.** After your last edit, run the project's tests, build or lint, and call
   `lane_evidence` with the exact command, its exit code and its output. Evidence counts only for
   exactly the content it ran on, so one more edit means running it again. Record failures too.
   Never record a run that did not happen.
5. **Propose.** Call `lane_propose` with a short summary, and claims that name the evidence ids
   behind them. Leave out claims you have no evidence for, or make them without ids so they show
   as unbacked.
6. **Feedback.** When the person sends it back, `lane_status` has their words, the files and the
   hunks they left out. Change that, check again, propose again.

Do not push, force-push or rewrite history yourself. Ask with `lane_request` and say why.
If `lane_status` says the target conflicts, follow the branchlane-conflicts skill.
If the tools are missing, Branchlane is not running or the token is not set. Say so and go on
with plain Git only if the person wants that.
