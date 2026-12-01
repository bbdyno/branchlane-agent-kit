# Branchlane Agent Kit

Run several coding agents in one repository without them stepping on each other, and review what
they did before it lands.

[Branchlane](https://bbdyno.github.io/Branchlane-Page/) is a native Git client for Mac. This kit
connects Claude Code, Codex and any other MCP client to it.

[한국어](README.ko.md)

## What agents get

- **A lane per task.** A branch and folder of its own, so two agents never edit the same checkout.
- **Early warning.** Which lines another agent or the main branch is changing, before anyone commits.
- **Evidence that cannot go stale unnoticed.** A test run counts only for exactly the content it ran on.
- **Conflicts as data** (Branchlane 2.4). Both sides, the base and the lines around them, settled part by part.
- **A person decides.** Pushes and history rewrites are asked for. Review is per file and per hunk.

Everything runs on your Mac. There is no account and no server of ours.

> **Version note.** `lane_take_in`, `lane_conflicts` and `lane_resolve` need Branchlane 2.4 or
> later. Everything else works with 2.3, and with 2.3 the conflicts skill falls back to plain Git.

## Set up

You need Branchlane with Pro. In Branchlane, open Settings > Agents, turn on **Let agents connect**,
choose **Add Agent**, and copy the Claude Code line. Each agent gets a token of its own, which can be
limited to one repository or removed without touching the others. The token is the part after
`Bearer`. Do not run that line if you use the plugin below. Make the token available to your agents
instead:

```bash
export BRANCHLANE_TOKEN="paste the token here"
```

Put that in your shell profile, or wherever you keep secrets. Do not commit it.

### Claude Code

```bash
claude plugin marketplace add bbdyno/branchlane-agent-kit
claude plugin install branchlane@branchlane
```

This adds the MCP server, two skills, and a checkpoint at the end of each turn inside a lane.

### Codex

Add [codex/config.toml](codex/config.toml) to `~/.codex/config.toml`, and
[codex/AGENTS.snippet.md](codex/AGENTS.snippet.md) to the `AGENTS.md` of your repository.

### Other MCP clients

[clients/mcp.json](clients/mcp.json) works for clients that read that format and expand
environment variables. Others take the URL and the `Authorization` header by hand.

## Try it

> Start a Branchlane lane to add retries to the sync engine. Run the tests and propose it.

Then look at the lane in Branchlane: what changed, which checks ran on exactly that content, and
what to leave out.

## Reference

- [Tools](docs/tools.md)
- [Developer docs](https://bbdyno.github.io/Branchlane-Page/developers/)

## License

Apache-2.0. Branchlane's name and icon are not part of it.
