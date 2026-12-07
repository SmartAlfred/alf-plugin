# Alf for Claude Code

Put the app you're building online with [Alf](https://runalf.com), from Claude Code. Alf runs apps, databases and docker-compose stacks on servers in Europe.

## Install

```bash
claude plugin marketplace add SmartAlfred/alf-plugin
claude plugin install runalf@runalf
```

Then ask Claude Code to put your project online, or run `/runalf:deploy`.

## What's in it

- **The `deploy` skill.** If the `alf` command line is missing, Claude asks you to install it (one line, from https://runalf.com/docs/cli). Then it asks you to sign in once in your browser. Then it runs `alf launch`, which writes a Dockerfile and an `alf.toml` where they're missing, creates the databases your code uses, deploys it and gives you the address.
- **Alf's MCP server** at `https://api.runalf.com/mcp`, so Claude can read logs, open previews, roll back and look after the app later. The first time, run `/mcp`, pick `alf` and choose Authenticate.

## What it sends where

- The MCP server talks to `api.runalf.com`, with the access you chose when you signed in (which organization, look or deploy, which projects).
- `alf launch` and `alf deploy` upload your project's files to Alf so it can build them. In a git repository that leaves out what git ignores, so normally no `.env` or `node_modules`.
- Nothing goes anywhere else. How Alf handles it: https://runalf.com/privacy

A new account's first team needs no payment method to start. Prices: https://runalf.com/pricing

## ChatGPT and Codex

`openai/` is the same plugin for OpenAI's plugin directory: the MCP server and the deploy skill, in the Agent Plugins format. `sh openai/build.sh` makes the ZIP to upload.

## Links

- Docs: https://runalf.com/docs/agents
- Privacy: https://runalf.com/privacy
- Terms: https://runalf.com/terms
- Contact: https://runalf.com/contact

MIT licensed.
