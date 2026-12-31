# Homebrew packages

One place for all leeguooooo tools: `brew install leeguooooo/tap/<name>`

| Name | What it does | Systems |
| --- | --- | --- |
| [`shikigami`](https://github.com/leeguooooo/shikigami) | Answers your chats while you are away | macOS, Linux |
| [`keytomo`](https://keytomo.leeguoo.com) | Password manager you host on your own Cloudflare account (preview, noncommercial use) | macOS, Linux |
| [`ocs`](https://github.com/leeguooooo/open-cross-session) | Lets Claude Code, Codex, Pi and Hermes sessions message and wake each other | macOS, Linux |
| [`sflow`](https://github.com/leeguooooo/session-flow) | Runs multi-step work across several AI coding sessions | macOS, Linux |
| [`chrome-use`](https://github.com/leeguooooo/chrome-use) | Drives your real, logged-in Chrome from any agent | macOS, Linux |
| [`mail-use`](https://github.com/leeguooooo/mail-use) | Mail from the command line, for you and your agents | macOS, Linux |
| [`chatgpt-use`](https://github.com/leeguooooo/chatgpt-use) | Your own ChatGPT for agents and scripts | macOS, Linux |
| [`discord-use`](https://github.com/leeguooooo/discord-use) | Your Discord messages from the command line | macOS, Linux |
| [`android-use`](https://github.com/leeguooooo/android-use) | Drives a real Android phone | macOS, Linux x64 |
| [`switch-use`](https://github.com/leeguooooo/switch-use) | Controls a Nintendo Switch | macOS Apple silicon, Linux |
| [`wrangler-accounts`](https://github.com/leeguooooo/wrangler-accounts) | Runs Wrangler against several Cloudflare accounts | macOS, Linux |
| [`htmldock`](https://github.com/leeguooooo/htmldock) | Uploads HTML made by agents to a private reader for your team | macOS, Linux x64 |
| [`cookie-use`](https://github.com/leeguooooo/cookie-use) | Keeps and applies logged-in website sessions | macOS |
| [`lark-use`](https://github.com/leeguooooo/lark-use) | Adds to lark-cli what the Lark and Feishu API leaves out | macOS |
| [`reminders-use`](https://github.com/leeguooooo/reminders-use) | Apple Reminders from the command line | macOS 14 or later |
| [`stop-slop-zh`](https://github.com/leeguooooo/stop-slop-zh) | Finds the marks of machine writing in Chinese text | macOS |
| [`bitwarden-use`](https://github.com/leeguooooo/bitwarden-use) | Bitwarden and Vaultwarden client with passkeys | macOS Apple silicon |
| [`message-use`](https://github.com/leeguooooo/message-use) | Reads iMessage and SMS, with verification codes | macOS Apple silicon |
| [`paste-use`](https://github.com/leeguooooo/paste-use) | Searches Pastyx clipboard history | macOS Apple silicon |
| [`claude-statusbar`](https://github.com/leeguooooo/claude-code-usage-bar) | Status line for Claude Code (`cs`) | macOS Apple silicon |

Mac apps: `brew install --cask leeguooooo/tap/<name>`

| Name | What it does | Needs |
| --- | --- | --- |
| [`shikigami-app`](https://github.com/leeguooooo/shikigami) | Shows and controls Shikigami | macOS 13, and `shikigami` |
| [`thermo`](https://github.com/leeguooooo/thermo) | Temperatures, fans and load of your Mac | macOS |
| [`pastyx`](https://github.com/leeguooooo/pastyx) | Clipboard history | macOS 14 |
| [`choosebrowser`](https://github.com/leeguooooo/choosebrowser) | Opens each link in the browser and profile you choose | macOS 26 |
| [`cookie-use-app`](https://github.com/leeguooooo/cookie-use) | Manages the sessions kept by cookie-use | macOS 26, Apple silicon |
| [`profile-use-app`](https://github.com/leeguooooo/profile-use) | Keeps your personal details for filling in forms | macOS 26, Apple silicon |

Tools from here do not update themselves. Use `brew upgrade`. The Mac apps may still do so.

If you installed a tool with its own script before, remove that copy from `~/.local/bin` or it may run instead.

To add a tool: put a template in `products/` (an app: `products/casks/`) and run `sh products.sh`. It needs a GitHub release whose files each have a `.sha256`, and its own updater must leave Homebrew's files alone; the templates here show a small launcher for that. A workflow then follows its releases twice an hour and installs it for real on both systems.

## Shikigami

[Shikigami](https://github.com/leeguooooo/shikigami) answers your chats while you are away and wakes agent sessions on replies.

```sh
brew install --adopt leeguooooo/tap/shikigami leeguooooo/tap/shikigami-app
```

The first is the command, for macOS and Linux. The second is the Mac app and needs the first. Name both: Homebrew trusts only what you name from a tap like this one. `--adopt` takes over an app that is there already. Shikigami keeps both up to date.

`update.sh` writes both files for the newest complete release and compares every download with its published checksum. A workflow runs it every 15 minutes and by hand; it uses only this repository's own token. When a release is taken back, both files return to the one before it; `brew upgrade` leaves whoever has it alone, and only typing `brew install` again brings the older one. Versions before 0.83.0 are never offered, because they would write into Homebrew's folders when they update themselves.

## Thermo

Install [Thermo](https://github.com/leeguooooo/thermo) on macOS to check temperatures, fan speeds and system load. The cask installs the app and links the `thermo` command.

### Install

```sh
brew install --cask leeguooooo/tap/thermo
```

### Verify

Open a terminal and run `thermo`. You should see a snapshot of the sensors available on your Mac.

### Update

Thermo updates itself. To update through Homebrew, run `brew upgrade --cask thermo`.
