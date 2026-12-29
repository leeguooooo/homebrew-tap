# Homebrew packages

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
