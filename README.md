# dotfiles

Managed with GNU Stow: each top-level folder is a package (`stow zsh`, `stow local`, ...). `.stowrc` targets `$HOME`, so run stow from this folder.

## Packages

| Package | What | OS |
|---|---|---|
| `zsh`, `local` | Shell config and scripts | both |
| `git`, `lazygit`, `bat` | Git, lazygit, bat | both |
| `tmux`, `nvim`, `ghostty` | Terminal setup | both |
| `ohmyposh` | Prompt | both |
| `caddy`, `homepage` | Home-server config | both |
| `hypr`, `waybar`, `themes` | Omarchy (Hyprland, Waybar, SAO theme) | Linux |

## Scripts (`local/.local/scripts`, on `$PATH`)

All support `-h` / `--help`.

| Script | What it does |
|---|---|
| `tmux-sessionizer` | fzf-pick a folder in `~/personal` and open/switch to its tmux session (`Ctrl-f` in zsh, `prefix f` in tmux) |
| `np <repo>` | Clone a GitHub repo into `~/personal` and jump into a tmux session for it |
| `ready-tmux` | Run `./.ready-tmux` (or `~/.ready-tmux`) to bootstrap a session |
| `sharingan [-a] [-f] [-i]` | Git health of every project: modified/untracked, ↑unpushed, ↓behind, stashes, no remote, not-in-git. `-f` fetch first, `-i` pick one & jump to its session. Exit 1 if anything needs attention |
| `ds` | Commit everything as `Sync: <date>` and push (daily notes sync) |
| `tmux-git-branch <dir>` | Prints the git branch for the tmux status bar |
| `mac-cleanup [-n]` | Clear dev caches (uv, npm, pip, brew, Go, Xcode, Docker); `-n` for a dry run |
| `ar-claude` | Run Claude Code via agentrouter.org (key in `~/.local/scripts/.env`, gitignored) |

## Shell helpers (`zsh/.zshrc`)

| Command | What it does |
|---|---|
| `cap <thought>` | Add `- <thought> (HH:MM)` under *Anything else* in today's daily note (`notes/10-daily/`), creating it from the template if needed. Before 4am counts as yesterday |
| `today` / `brain` | Open today's daily note / the notes vault in nvim |
| `ta` | Attach to tmux (or start a `Work` session) |
| `nvm` | Lazy-loaded; the default node is on `PATH` without it |

Works on macOS and Linux (Omarchy): OS-specific bits (`open`, clipboard, archlinux plugin) are guarded.
