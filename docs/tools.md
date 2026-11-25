# Tools

Every tool takes `path`, the folder you work in. `lane_id` can be left out inside a lane's folder.
Tools marked 2.4 need Branchlane 2.4 or later, which is not on the App Store yet (2.3 is).

| Tool | Needs | Does |
|---|---|---|
| `lane_begin` | `path`, `intent` | Starts a lane: a branch and a folder of its own |
| `lane_status` | `path` | Read-only. State, stale evidence, feedback, overlaps with other work |
| `lane_checkpoint` | `path` | Snapshots the folder, uncommitted work included |
| `lane_evidence` | `path`, `command`, `exit_code` | Records that a command ran on exactly this content |
| `lane_propose` | `path`, `summary` | Asks the person to review |
| `lane_take_in` (2.4) | `path` | Merges the target into the lane; lists conflicts if it stops |
| `lane_conflicts` (2.4) | `path` | Read-only. Each conflicting part with base, both sides and context |
| `lane_resolve` (2.4) | `path`, `file` | Settles one file and stages it |
| `lane_request` | `path`, `action` | Asks to push, force-push or rewrite history |

The server listens on 127.0.0.1 only, needs a token, and refuses requests from web pages. The full
protocol is in the [developer docs](https://bbdyno.github.io/Branchlane-Page/developers/).
