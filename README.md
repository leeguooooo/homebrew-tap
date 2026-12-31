# Homebrew packages

One place for all leeguooooo tools: `brew install leeguooooo/tap/<name>`

| Name | What it does | Systems |
| --- | --- | --- |
| [`shikigami`](https://github.com/leeguooooo/shikigami) | Answers your chats while you are away | macOS, Linux |
| [`keytomo`](https://keytomo.leeguoo.com) | Password manager you host on your own Cloudflare account (preview, noncommercial use) | macOS, Linux |
| [`mail-use`](https://github.com/leeguooooo/mail-use) | Mail from the command line, for you and your agents | macOS, Linux |
| [`cookie-use`](https://github.com/leeguooooo/cookie-use) | Keeps and applies logged-in website sessions | macOS |
| [`bitwarden-use`](https://github.com/leeguooooo/bitwarden-use) | Bitwarden and Vaultwarden client with passkeys | macOS, Apple silicon |
| [`thermo`](https://github.com/leeguooooo/thermo) (`--cask`) | Temperatures, fans and load of your Mac | macOS |

If you installed a tool with its own script before, remove that copy from `~/.local/bin` or it may run instead.

To add a tool: put a template in `products/` and run `sh products.sh`. It needs a GitHub release whose files each have a `.sha256`, and its own updater must leave Homebrew's files alone. A workflow then follows its releases twice an hour and installs it for real on both systems.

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
