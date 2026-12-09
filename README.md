# Aidan's dotfiles

Moving towards one-liner setup of a development machine. Written for Mac, but lots is applicable on other UNIX machines.

## Getting Started

1. Fork this repo
1. Run the following in a terminal:

   ```bash
   cd ~
   git clone YOUR_FORK_URL.git
   cd dotfiles
   ./init.sh
   ```

The playbook uses `sudo`'s native prompt for privileged tasks, allowing macOS Touch ID when it is enabled. The first run may require your password before the playbook enables Touch ID for sudo.

To update an existing setup, run `update` from any directory. It pulls this repository and runs the same setup as `./init.sh`. Both commands upgrade all installed Homebrew packages, including those outside the Brewfile, and install and select the latest versions of all installed asdf plugins. They skip updating the `git-plugins` checkout when it has uncommitted or untracked changes.

You may need to run `./init.sh` a few times for it to successfully complete.

## Agent instructions

[`agents/AGENTS.md`](agents/AGENTS.md) holds my writing and coding style, for AI coding agents. `./init.sh` symlinks it to the global instructions file for Claude Code (`~/.claude/CLAUDE.md`), Codex (`~/.codex/AGENTS.md`), and Gemini CLI (`~/.gemini/GEMINI.md`), so edit it here rather than there.

## Manual steps

### OSX settings

...that need to be changed manually:

- Keyboard
  - [Change modifier keys](https://support.apple.com/guide/mac-help/change-the-behavior-of-the-modifier-keys-mchlp1011/mac) to have Caps Lock act like Control
  - [Speed up the key repeat and shorten the delay](https://support.apple.com/guide/mac-help/set-how-quickly-a-key-repeats-mchl0311bdb4/mac)
- [Remove extraneous items from the Dock](https://support.apple.com/guide/mac-help/dock-mh35859/mac#mchlpf80766d)
- Trackpad
  - Increase tracking speed
  - Turn on App Expose
  - [Turn off "swipe between pages"](https://support.apple.com/guide/mac-help/change-trackpad-preferences-mchlp1226/10.14/mac/10.14)
- Finder
  - [Add folders to sidebar](https://support.apple.com/guide/mac-help/customize-finder-toolbar-sidebar-mac-mchlp3011/mac)
  - [Enable Path Bar](https://www.lifewire.com/use-macs-hidden-finder-path-bar-2260868)
- Set default browser
- Bluetooth
  - Pair headphones
  - Show Bluetooth menu in menu bar
- [Automatically keep up to date](https://support.apple.com/guide/mac-help/get-macos-updates-mchlpx1065/mac)

### Other

- Install Purchased items from App Store
- [Set up the VSCode command line helper](https://code.visualstudio.com/docs/setup/mac#_launching-from-the-command-line)
- [Visual Studio Code: Turn on Settings Sync](https://code.visualstudio.com/docs/editor/settings-sync#_turning-on-settings-sync)

## Web-Based Tools

- [Fast.com](https://fast.com/)
- [MITM.cool](http://mitm.cool/)
- [RequestBin](http://requestb.in/)
- [W3C Markup Validation Service](http://validator.w3.org/)

## See Also

- [Zach Holman's](http://zachholman.com/) talk [Ruby Patterns from GitHub's Codebase](http://speakerdeck.com/u/holman/p/ruby-patterns-from-githubs-codebase?slide=7)
- [GitHub does dotfiles](http://dotfiles.github.com)
- [Flatiron School Environmentalizer](https://github.com/flatiron-school/environmentalizer/)
- Automation
  - [pivotal_workstation](https://github.com/pivotal/pivotal_workstation)
  - [soloist](https://github.com/mkocher/soloist)
  - [Kitchenplan](https://github.com/kitchenplan/kitchenplan)
  - [Boxen](https://boxen.github.com)
  - [Strap](https://github.com/mikemcquaid/strap)
