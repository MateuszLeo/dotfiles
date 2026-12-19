# dotfiles

macOS and Ubuntu on WSL, managed with [chezmoi](https://www.chezmoi.io).

## New machine

**Windows**: in PowerShell, then restart if asked and open Ubuntu:

```powershell
irm https://raw.githubusercontent.com/MateuszLeo/dotfiles/main/windows/setup.ps1 | iex
```

In Docker Desktop, turn on WSL integration for Ubuntu.

**Ubuntu or macOS** (on a Mac, `git` first offers to install the Command Line Tools):

```sh
git clone https://github.com/MateuszLeo/dotfiles.git ~/projects/dotfiles
~/projects/dotfiles/install.sh
```

Files that get replaced are first copied to `~/.dotfiles-backup`.

Then create an SSH key and switch the clone to SSH:

```sh
ssh-keygen -t ed25519
gh auth login    # choose SSH and upload the key
git -C ~/projects/dotfiles remote set-url origin git@github.com:MateuszLeo/dotfiles.git
```

**Mac only**: to use a dev instance that runs on the PC, open Rex once, then add the PC's
Rex address (`rex server status` there prints it) to `~/.zshrc.local`:

```sh
export DEV_REMOTE_SERVER=https://<pc>.<tailnet>.ts.net
```

## Day to day

| | |
|---|---|
| `chezmoi diff` | what `apply` would change |
| `chezmoi apply` | apply the repo to this machine |
| `chezmoi update` | pull, then apply |
| `chezmoi re-add` | copy edits made in `~` back to the repo |

This repo is public. Secrets and machine-specific shell settings go in
`~/.zshrc.local`, which is not tracked.

Packages: `Brewfile` (macOS), `.chezmoiscripts/run_onchange_before_10-packages.sh.tmpl`
(apt) and `.chezmoiexternal.toml.tmpl` (pinned Linux binaries).
