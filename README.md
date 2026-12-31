# dotfiles

zsh, git, Ghostty and macOS settings, set up by [mise](https://mise.jdx.dev/bootstrap.html).
`mise/config.toml` declares everything: Homebrew packages, tool versions, symlinks and macOS defaults.

## Setup

Needs macOS on Apple Silicon and [Homebrew](https://brew.sh). Ghostty is configured here but not installed; install it yourself.

```sh
git clone <this repo> ~/code/dotfiles
brew install mise
mkdir -p ~/.config
ln -s ~/code/dotfiles/mise ~/.config/mise
echo 'env = ["work"]' > ~/code/dotfiles/mise/miserc.local.toml   # or "home"
$EDITOR ~/code/dotfiles/mise/config.local.toml                   # your name and email, see below
mise bootstrap --dry-run   # preview
mise bootstrap             # apply
```

`mise bootstrap` works from any directory. Afterwards: `mise bootstrap status` shows drift, and
`mise bootstrap --only dotfiles` or `--only macos-defaults` applies one part.
On the home profile, start OrbStack before the first run, or add `--skip compose` and run it again later.

## Updating

`mise bootstrap` installs what is missing but never upgrades. `upgrade-all` (a shell function) does:
it upgrades mise, the declared Homebrew packages, the mise tools, and the cloned plugin repos.

## Profiles

`mise/miserc.local.toml` (not tracked) picks this machine's profile; `MISE_ENV=home mise …` overrides it for one command.
`mise/config.local.toml` (not tracked either) holds your own values and overrides the other files.
`config.toml` is shared; `config.work.toml` and `config.home.toml` add to it or override it.
- **work** adds the 1Password and gcloud CLIs and uses Iosevka in Ghostty.
- **home** adds desktop apps, media and file-watching CLIs, AI coding tools, the [local AI setup](local-ai/README.md),
  and uses Fira Code in Ghostty.

## Your own values

Nothing personal is kept in the repo. Put your values in `mise/config.local.toml`:

```toml
[vars]
git_name = "Your Name"
git_email = "you@example.com"
# mlx_model = "owner/model-name"   # home profile: the local AI model
```

`git_name` and `git_email` become the git and jj identity. Without them the identity is left out,
and git asks for it on the first commit. The other `[vars]`, such as the terminal font, are at the top of `config.toml`;
profile files and the local file can override any of them.

`github_ssh_key` is the path of the machine's SSH key for GitHub. It is empty by default and set on the home profile.
When set, commits are signed with that key, pushes to GitHub go over SSH, and ssh offers only that key to github.com.
The key has to be loaded in the ssh agent for signing to work.

## What you get

- **zsh:** Starship prompt, three oh-my-zsh plugins (git, sudo, extract) sourced straight from the clone without the framework,
  fzf with fzf-tab completion menus and fzf-git.sh (Ctrl-G chords), atuin on Ctrl-R, substring history search on the arrows.
  The first time, run `atuin import auto` to bring in the existing history.
- **git:** delta as pager, rebase on pull, and a global pre-commit hook that refuses staged lines containing `NOCOMMIT`
  (Markdown files are exempt; bypass with `--no-verify`). jj is installed with the same identity.
- **Ghostty:** quick terminal on cmd+backtick, a resize mode for splits on cmd+shift+r, and extra command palette entries.
- **Claude Code status line:** to reuse the Starship prompt, add this to `~/.claude/settings.json`:
  `"statusLine": { "type": "command", "command": "starship statusline claude-code" }`

## Layout

| Path | Linked to |
| --- | --- |
| `mise/` | `~/.config/mise` |
| `zsh/zshrc`, `zsh/zprofile` | `~/.zshrc`, `~/.zprofile` |
| `git/config`, `git/ignore` | `~/.gitconfig`, `~/.config/git/ignore` |
| `git/identity` | `~/.config/git/identity` (rendered from the profile, not a symlink) |
| `git/hooks/nocommit` | `~/.config/git/hooks/nocommit` |
| `jj/config.toml` | `~/.config/jj/config.toml` (rendered from the profile, not a symlink) |
| `vim/vimrc` | `~/.vimrc` |
| `atuin/config.toml` | `~/.config/atuin/config.toml` |
| `ghostty/config` | `~/.config/ghostty/config` |
| `ghostty/font` | `~/.config/ghostty/font` (rendered from the profile, not a symlink) |
| `starship/starship.toml` | `~/.config/starship.toml` |
| `ssh/config` | `~/.ssh/config` (machine-specific hosts go in `~/.ssh/config.d/`) |
| `ssh/home` | `~/.ssh/config.d/profile` (home only, rendered from the profile) |
| `local-ai/bin/*` | `~/.local/bin/*` (home only) |
| `local-ai/` | `~/.config/local-ai` (home only) |

Machine-specific settings go in `~/.zshrc.local` and `~/.gitconfig.local` (not tracked).
macOS defaults are backed up to `~/.local/state/macos-defaults/<timestamp>/` before they are written.
Applying them restarts Finder and the Dock, so a full `mise bootstrap` does that every time.
