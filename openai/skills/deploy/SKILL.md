---
name: deploy
description: Put the project in the working directory online with Alf (runalf.com) and give the user its address. Use when the user asks to deploy, host, publish or ship what they built, put it online, make it live, or get a link they can share. Also for a new version of an app that is already on Alf, and for checking on it (logs, what's wrong, rolling back).
---

# Put this project online with Alf

Alf is a hosting platform with servers in Europe. You do the work with Alf's command line, `alf`. The user approves one thing in their browser: signing in.

## 1. Check that alf is installed

`alf version` says whether it is. If it isn't, don't install it yourself: ask the user to install it from https://runalf.com/docs/cli (one line for macOS, Linux or Windows), and carry on once `alf version` works. If it's installed but not found, try `~/.local/bin/alf`.

## 2. Sign in, if nobody is

`alf whoami` says who is signed in. If nobody is, run `alf login`. It prints a link and a code, then waits up to 10 minutes:

- Show the user both. Ask them to open the link, sign in or make an account, and check that the code matches.
- Run it so your shell doesn't stop it sooner: in the background, or with a long timeout. If the link runs out, run `alf login` again for a new code.

## 3. Launch it

In the project's directory:

```bash
alf launch --yes --wait
```

It works out what the code is (a docker-compose file, a Dockerfile, or an app it knows: Node.js, Python, Ruby, PHP, Go, Rust, Java, .NET, Elixir, Deno, static sites). It writes a Dockerfile and an alf.toml where they're missing, makes the project and the databases the code uses, deploys it and waits until it's live or has failed. A first build takes a few minutes. If your shell stops waiting, the deploy carries on: `alf deployments` shows how it went.

- **"needs a payment method"**: the user adds one at https://runalf.com/app/billing, then you run the same command again.
- **"Until a payment method is added, …"**: the free start has smaller limits. Stay within them, or the user adds a payment method.
- **It failed**: it says why. `alf doctor` says what's wrong with a service and what to do, and `alf logs <service>` shows what it printed. Fix it and run `alf deploy --wait`.

## 4. Tell the user

Give them the app's address (`alf services` lists it). Say that launch wrote a Dockerfile and an alf.toml, and that both belong with the code, so they should be committed.

Secrets never go in commands you run or in files. Ask the user to run `alf env set --secret NAME` themselves; it asks for the value.

## Later

- A new version: `alf deploy --wait` in the same directory.
- Try a change without touching the live app: `alf deploy --preview NAME --wait` makes a copy of the project under that name.
- Something is wrong: `alf doctor`, then `alf logs <service>`.
- Back to the version before: tell the user what you want to roll back and why, and after they agree run `alf rollback <service> --yes`.

This plugin also connects you to Alf's MCP server (`alf`), with tools for the same jobs.

## Without a shell on the user's machine

In ChatGPT you can't run `alf` on the user's computer. Use Alf's tools instead: `create_service` runs a container image, and `upload_code` deploys the code in a directory by giving the user one command to run there. Then `wait_for_deployment` until it's live or failed, and give the user the address.

More: https://runalf.com/docs/cli.md and https://runalf.com/docs/launch.md.
