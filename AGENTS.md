# AGENTS.md — klen/dotfiles

Personal macOS/Linux dotfiles. Symlinked into `$HOME` with GNU Stow,
machine setup with Ansible. There is no build step, no CI, and no test suite for the
dotfiles themselves — only the two sub-projects below have real tests.

## Repository overview

Every top-level directory is a **Stow package** except `install/` (playbooks, opted out
via `.stow-local-ignore`) and `node_modules/` (scratch): its tree mirrors `$HOME`.

```
agents/   pi coding agent config (extensions in TS, skills, prompts, themes) and
          opencode config (agents/, commands/, skills/, tools/)
bash/     .bashrc/.bash_profile, init.sh, completions, prompt
common/   shared configs (bat, hunk, lazygit, rumdl, smartcd) + shell/ hooks (shell
          helpers, aliases, less, dotfiles) + bin/
docker/   docker shell helpers
git/      git config, ignore, hooks (python multihooks), commit templates
homebrew/ Homebrew env/PATH + hooks in shell/homebrew/ (brew-only)
langs/    one Stow package per language (go, js, lua, python, ruby, rust); a stow dir of
          its own (`stow -d langs`), stowed by a separate `make stow` call
nvim/     Neovim 0.11 config (has its own AGENTS.md — read it before touching)
pass/     pass extension (`otp.bash`) + its test
terminals/ one Stow package per terminal emulator (alacritty, ghostty, iterm2, kitty);
          stow dir of its own (`stow -d terminals`)
tmux/     tmux.conf split into theme/keymap/menu, bin/ helper scripts, session layouts
vim/      vim config; plugged/ is vendored and must not be edited
workmux/  workmux config, plugins, menus
zsh/      zshrc, functions, exports, prompt (ZDOTDIR=~/.config/zsh)
install/  Ansible playbooks (not a Stow package); inventory is at repo root
```

Mostly bash/zsh, Lua (nvim), vimscript, TypeScript (agent extensions), plus JSON/YAML.

## High-risk commands

| Command | Risk |
|---|---|
| `make` (default: `update ansible stow`) | Fetches+rebases `origin/main`, runs Ansible, then Stow-links **every** package over `$HOME`. |
| `make stow` / `make unstow` | Moves real `~/.bashrc`/`~/.bash_profile` to `.bak` and relinks; unstow deletes the symlinks. Stow aborts on leftover conflicts — stop and look, never `--adopt` blindly. |
| `make ansible` / `make server` | Runs playbooks with `sudo` (`-k`/`-K` prompt for passwords). Modifies ssh keys, authorized_keys, system packages. |
| `make desktop` | Installs Homebrew casks, apps and fonts; touches macOS defaults (`killall Dock/Finder`). |
| `make -C nvim/.config/nvim clear` | `rm -rf ~/.local/{share,state}/nvim ~/.cache/nvim` — destroys installed plugins and persistent undo. |
| `make update` | `git rebase origin/main` — fails or drops work if the tree is dirty. |
| `git clean -fdx`, `git reset --hard` | Deletes local config edits that are not yet committed. |
| `nvim`, `vim`, `tmux attach` in a tool shell | Wait for a TTY and hang. |
| `~/.config/tmux/bin/reload`, `killall`/`pkill` helpers | Affect the user's live session. |

Never commit or push; ask first. Ask before any command above.

## Safe validation

```bash
bash -n <file>                                  # syntax check one shell script
for f in $(git ls-files '*.sh' '*.bash'); do bash -n "$f" || echo "FAIL $f"; done
shellcheck <file>                               # installed; noisy on sourced snippets
stylua --check nvim/.config/nvim                # nvim Lua formatting
luac -p <file.lua>                              # single Lua file
bash pass/.config/pass/tests/otp.test.bash      # RFC 6238 OTP vectors (~instant)
make -C agents/.config/agents/extensions/aliases test   # tsc + node --test; needs `npm i` in that dir,
                                                        # writes gitignored dist/
```

Optional load check for the nvim config, from `nvim/.config/nvim`:
`nvim --headless -u init.lua -c 'qa'` — note this may install/update plugins on first
run and is slower than `luac -p`.

`git status --short`, `git diff`, `stow -n -v -t $HOME <pkg>` (dry run) are always safe.

## Editing guidelines

- **Stow layout:** a file at `<pkg>/.config/foo/bar` becomes `~/.config/foo/bar`. Add
  new files in the same nested shape; never create `~`-relative paths at package top
  level unless they are dotfiles like `.bashrc`/`.zshrc`.
- **Shell:** bash and zsh scripts use 2-space indent, `#!/usr/bin/env bash`, and are
  sourced rather than executed in `shell/`, `include/` and `aliases/` dirs — guard those
  with `command -v tool >/dev/null 2>&1 || return` style early exits (`type -P` is a
  bashism and returns "bad option" in zsh).
- **Shell hooks live in `.config/shell/NN-name.sh`** of any package: both
  `bash/.config/bash/init.sh` and `zsh/.config/zsh/zshrc` source
  `~/.config/shell/[0-9][0-9]-*.sh` in glob order, so adding a file needs no wiring —
  but it must work in *both* shells, branching on `$BASH_VERSION`/`$ZSH_VERSION` for
  anything shell-specific (completions, `eval "$(tool init shell)"`, prompts).
  `10-` runs before `50-`: env/PATH/integrations that other hooks need go early
  (`10-homebrew`), plain app hooks late. Tool-specific hooks that must not run without
  the tool go in `shell/homebrew/` — sourced by `10-homebrew.sh` only when `brew` exists.
- **Everything else gets wired in explicitly** (`zsh/.config/zsh/zshrc`
  `zsh_add_file`, `index.sh` in include dirs). Adding a file alone changes nothing.
- **TypeScript in `agents/.config/agents/extensions/`:** double quotes, semicolons,
  2 spaces, ESM. `langs/js/.prettierrc.json` (no semicolons, single quotes) applies only to
  the `js/` package, not to these extensions.
- **Commit messages:** conventional commits with the Stow package as scope —
  `fix(pass):`, `feat(tmux):`, `perf(nvim):`, `chore:`. Keep one logical change per
  commit; the existing log is the style guide.
- Behavior-preserving edits only unless asked. Comment only the non-obvious why.

## Files and directories to avoid

| Path | Why |
|---|---|
| `vim/.config/vim/plugged/` | Installed by vim-plug at runtime and gitignored; edit `vimrc`/`plugins/` instead. |
| `common/.config/smartcd/source/` | Git submodule — update via `git submodule update --init`, don't edit in place. |
| `install/vars.yml` | Contains authorized SSH keys and fingerprints; review for secrets. |
| `agents/.config/agents/sessions/`, `auth.json`, `archive/` | Agent history and credentials — gitignored, never commit or copy out. |
| `agents/.config/agents/{settings,models,keybindings}.json` | Live runtime config of the running agent; editing mid-session can break the current process. |
| `agents/.config/agents/AGENTS.md` | Global agent prompt stowed to `~/.config/agents/AGENTS.md`; affects every future session. |
| `nvim/.config/nvim/nvim-pack-lock.json` | Managed by `vim.pack`; regenerate, don't hand-edit. |
| `.ansible/`, `node_modules/`, `.DS_Store`, `*.retry` | Untracked scratch/local state. |

**Secrets:** the password store (`~/.password-store`) lives outside the repo by design.
Never add keys, tokens, or `pass` entries here — `common/.config/klen.pub` is the only
public key intentionally tracked.

## Repo-specific notes

- `inventory` (repo root) contains a single host line used by the playbooks.
- The `dotfiles` shell helper (`common/.config/shell/50-dotfiles.sh`) hardcodes
  `DOTFILES_DIR="$HOME/dotfiles"` — the repo is expected there.
- tmux config is split: `tmux.conf` sources `theme.conf`, `keymap.conf`, `menu.conf`;
  the menu/ dir drives `bin/apps-menu.sh`. Add a menu item by adding a `menu/*.sh` file.
- zsh plugins are cloned at runtime into `zsh/.config/zsh/plugins` (gitignored).
- `nvim/.config/nvim/AGENTS.md` is the authoritative guide for the Neovim config;
  `agents/.config/agents/AGENTS.md` is the global agent prompt. Both override this file
  for their subtree — read them first.

## Good defaults for agents

1. Prefer reading `git diff`/`git status` and the touched file over running anything.
2. Validate with `bash -n`, `luac -p`, or the OTP test — never by applying the config
   to the live `$HOME` (`make stow`).
3. Change only the package the task names; do not restructure packages or rename
   directories.
4. A new top-level dir is picked up by `make stow` automatically (`STOW_PKGS` in the
   `Makefile`); a new language goes under `langs/`, a new terminal under `terminals/`
   (`LANG_PKGS`/`TERM_PKGS` glob those dirs).
   Anything that is not a package opts out with `.stow-local-ignore` (see `install/`),
   only `node_modules/` needs the `filter-out` list.
5. Leave `.DS_Store`, lockfiles, and generated artifacts alone; report them instead of
   deleting.
