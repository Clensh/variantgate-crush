# VariantGate for Crush

A [Crush](https://github.com/charmbracelet/crush) plugin that asks a person before Crush runs a shell command, writes or edits a file, fetches or downloads from the web, starts a subagent or uses an MCP tool. The person approves or denies from the [VariantGate](https://variantgate.com/?utm_source=github&utm_medium=crush-readme) inbox, a phone notification, Slack, Teams or Telegram. A no blocks the call and tells the model why.

It works in the terminal app, with `--yolo` and `-yy`, and in `crush run`, which otherwise runs every tool without asking anyone. Crush runs `PreToolUse` hooks before its own permission check, so a no holds in every mode.

## Install

Needs Crush 1.0 or later and Node.js 20 or later.

```sh
crush plugin install Clensh/variantgate-crush
```

Then give it an agent key, once per computer:

```sh
npx -y https://variantgate.com/sdk/variantgate-agent-0.32.3.tgz login
```

That opens the browser to sign in or make a free account and saves a key on this computer. Or make a key on the Agents page at [variantgate.com](https://variantgate.com/login?from=crush-readme) and set `VARIANTGATE_KEY` in the environment Crush starts in.

Start Crush again. Every call except the tools that only look (`view`, `ls`, `glob`, `grep`, `todos`, job listings and output, `crush_info`, `crush_logs`, language-server lookups) now waits for a yes.

## How it behaves

- **Approved:** the hook prints nothing and Crush goes on with its own permissions. In the terminal app without `--yolo`, Crush asks you too.
- **Denied, approved with changes, expired or withdrawn:** the call is blocked with the reason.
- **No key, or the service cannot be reached:** the call is blocked.
- **Node.js missing:** the plugin blocks the call itself. Crush lets a call run when a hook cannot start, so the command checks for `node` first.
- **Nobody answers in 100 seconds:** the request is withdrawn and the call is blocked, well inside the hook's 150 second timeout. Set `VARIANTGATE_CRUSH_HOOK_WAIT` (at most 110) in Crush's environment to change the wait.
- **Subagents:** Crush runs no hooks for a subagent's own tool calls, so starting one (`agent`, `agentic_fetch`) is asked about, and the request says its calls are not checked.

Requests are named `crush` in the inbox, grouped by Crush session, and use the same action names as the Claude Code hook (`shell.run`, `file.write`, `file.edit`, `web.fetch`, `mcp.<server>.<tool>`), so one set of rules covers both.

## What is in this repository

- `variantgate.sh`: one `hook add PreToolUse` line, the same command `variantgate setup crush` writes (Crush runs an identical hook command once, so having both does not ask twice). It starts the open-source `variantgate` command ([packages/agent](https://github.com/Clensh/variantgate-agent/tree/main/packages/agent)) through npx, pinned to one version; npm keeps it after the first download.

Crush installs only the `.sh` files at a repository's root, so the command cannot be bundled here. If you would rather not use npx, run `npm install -g https://variantgate.com/sdk/variantgate-agent-latest.tgz` and `variantgate setup crush` instead of this plugin.

Remove it with `crush plugin uninstall Clensh/variantgate-crush`.

Guide: [variantgate.com/docs/integrations/crush](https://variantgate.com/docs/integrations/crush?utm_source=github&utm_medium=crush-readme). MIT licensed.
