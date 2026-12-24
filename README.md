# dotfiles

My macOS development setup: Zsh, Ghostty, Git and Homebrew.

Originally forked from [Luca's dotfiles](https://github.com/lucavh/dotfiles).

## Installation

```bash
xcode-select --install
git clone <repository-url> ~/.dotfiles
cd ~/.dotfiles
bash bootstrap.sh
```

The script asks for confirmation, then:

1. Pulls the latest changes
2. Installs Homebrew, everything in the `Brewfile`, and `dirdotenv` (via uv)
3. Links the config files to your home directory

Using this yourself? Change the name and email in `.gitconfig` first.

## What's inside

| File | Description |
| --- | --- |
| `bootstrap.sh` | Sets everything up, safe to run again |
| `brew.sh` | Installs Homebrew, packages and uv tools |
| `Brewfile` | List of command line tools, apps and fonts |
| `zshrc` | Shell config, linked to `~/.zshrc` |
| `.gitconfig` | Git config, linked to `~/.gitconfig` |
| `ghostty/config` | Terminal config, linked to `~/.config/ghostty/config` |
| `.pre-commit-config.yaml` | Code quality hooks, run with prek |
| `renovate.json` | Monthly updates for hooks and GitHub Actions |

## Shortcuts

| Command | Description |
| --- | --- |
| `z <name>` | Jump to a folder you visited before |
| `zi` | Pick a visited folder from a list |
| `Ctrl+R` | Search command history |
| `Ctrl+T` | Find a file and insert its path |
| `zcfg` | Edit the shell config |
| `gcfg` | Edit the Ghostty config |
| `reload` | Restart the shell to apply changes |
| `git s` | Short git status |
| `git d` | Show all changes since the last commit |

## Maintenance

The config files are symlinks, so edits apply to this repository directly.
Commit them to keep them.

- **Add a tool:** add it to the `Brewfile` and run `brew bundle`
- **Update tools:** run `brew update && brew upgrade`
- **Enable the hooks:** run `prek install` once after cloning
- **Run the hooks manually:** run `prek run --all-files`
- **Update the hooks:** merge the pull requests from Renovate

If you move this folder, run `bash bootstrap.sh` again to fix the links.

## License

MIT
