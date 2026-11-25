## Branchlane lanes

This repository is worked on by several agents at once. Each task is a lane: a branch and folder of
its own, reviewed in Branchlane.

- Start with `lane_begin`, and work only in the folder it returns. In a folder under
  `.branchlane/lanes`, you are in a lane already.
- Call `lane_status` before you start and before you propose. It names work that touches the same
  lines, and feedback to act on.
- After your last edit, run the checks and record each with `lane_evidence`. Then `lane_propose`,
  naming the evidence behind each claim.
- On conflicts with the target: `lane_take_in`, then `lane_conflicts` and `lane_resolve`. Keep what
  both sides meant, run the checks again, and say what you decided. Before Branchlane 2.4 those
  tools are missing: run `git merge` with the target in the lane's folder instead.
- Ask with `lane_request` before any push or history rewrite.
