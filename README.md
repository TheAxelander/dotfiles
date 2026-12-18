# Dotfiles

Each folder is a package that [GNU Stow](https://www.gnu.org/software/stow/) links into the home folder. [dotfiles-tui](https://github.com/TheAxelander/dotfiles-tui) picks the packages, backs up existing files and runs stow.

## Install

Use the package manager of your system for the first line (`apt`, `dnf`, `pacman`, `brew`). Binaries exist for Linux (x86_64, aarch64) and macOS (Apple Silicon).

```bash
apt install git stow curl

git clone https://github.com/TheAxelander/dotfiles.git ~/.dotfiles

mkdir -p ~/.local/bin
curl -fL -o ~/.local/bin/dotfiles-tui \
  "https://github.com/TheAxelander/dotfiles-tui/releases/latest/download/dotfiles-tui-$(uname -s)-$(uname -m)"
chmod +x ~/.local/bin/dotfiles-tui

~/.local/bin/dotfiles-tui
```

## Usage

```bash
dotfiles-tui                  # interactive list
dotfiles-tui git zsh ssh      # skips the list (e.g. for ansible)
dotfiles-tui --dry-run zsh    # only prints what would be done
dotfiles-tui --list           # packages and their status
```

If the command is not found, add `~/.local/bin` to your `PATH`.

In the list, packages that are already stowed start checked. Checked packages are stowed or re-stowed, and unchecking a stowed package unstows it. Nothing changes before you confirm.

Existing files that are in the way are moved to `~/.local/state/dotfiles-tui/backups/<timestamp>/`.

## Add a package

1. Create a folder that mirrors the home folder, for example `btop/.config/btop/btop.conf` for `~/.config/btop/btop.conf`.
2. Add it to `dotfiles.yaml`. The tool only offers packages listed there.
3. Check it with `dotfiles-tui --dry-run btop`, then stow it with `dotfiles-tui btop`.

The tool reads `~/.dotfiles`. For another clone, add `--dir <path>`.

## dotfiles.yaml

The file is in the root of this repo. The smallest entry is a folder name with a description:

```yaml
packages:
  btop:
    description: btop system monitor
```

| Key | Required | Meaning |
|---|---|---|
| `description` | yes | Text shown in the list |
| `os` | no | `linux` or `macos`. Without it, the package is offered on both |
| `private_dirs` | no | Folders to create with mode 0700 if they are missing |
| `files` | no | Files to write instead of link, each with `path` and `content` |

All paths are relative to the home folder. An example with every key:

```yaml
packages:
  # Different files per system: one package each
  gpg:
    description: GnuPG and agent
    os: linux
    private_dirs: [.gnupg]
  gpg-macos:
    description: GnuPG and agent for macOS
    os: macos
    private_dirs: [.gnupg]

  # Links .config/myzsh and writes a ~/.zshrc that loads it
  zsh:
    description: zsh config
    files:
      - path: .zshrc
        content: |
          source "$HOME/.config/myzsh/.zshrc"
```

- A file under `files` is left alone if it already contains the given lines, so local additions are kept.
- Two packages for the same system cannot contain the same file.
- Unknown keys and listed packages without a folder are errors.
