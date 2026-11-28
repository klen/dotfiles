# KK dotfiles

![Screenshot of my shell prompt](https://raw.githubusercontent.com/klen/dotfiles/master/.github/screenshot.png)

My personal configuration for macOS and Linux: shell, tmux, Neovim, git, the
coding agent, and the small scripts I use every day. Every top-level directory
except `install/` (playbooks) is a [GNU Stow](https://www.gnu.org/software/stow/)
package, so the repo mirrors `$HOME` and installing it means linking, not copying.

## Warning

**Don't blindly use my settings unless you know what that entails.** These are
tuned for my machine, my keyboard layout and my habits. Fork the repo, read the
code, and delete what you don't need. Use at your own risk.

## Install

```bash
git clone https://github.com/klen/dotfiles.git ~/dotfiles
cd ~/dotfiles
make
```

`make` runs three things: `make update` (fetch, rebase onto `origin/main`, init
the one submodule), the Ansible playbook that installs system packages, and
`stow` for every package. It asks for your password once (Ansible uses `sudo`),
and moves existing `~/.bashrc` / `~/.bash_profile` files aside as `.bak` before
linking.

Keep the clone at `~/dotfiles`: the `dotfiles` shell helper hardcodes that path.

Requirements: `git`, `stow`, and `ansible` (`make ansible-install` will try
brew/apt/yum). Neovim 0.11+ for the nvim config; plugins install themselves on
first launch.

## Targets

| Target | What it does |
| --- | --- |
| `make` | update, ansible, stow |
| `make update` | fetch and rebase onto `origin/main`, init submodules |
| `make ansible` | system packages and ssh keys for this machine |
| `make server` | the macOS server profile instead of the laptop one |
| `make desktop` | Homebrew casks (apps, fonts) and macOS defaults |
| `make stow` / `make unstow` | link or remove the packages in `$HOME` |
| `make ansible-install` | install ansible via brew/apt/yum if missing |
| `make eslint` | installs eslint plugins globally into `$HOME`; rarely needed |
| `make help` | list the targets from the Makefile |

`make epel` is a leftover for RedHat 7 and can be ignored.

`make unstow` deletes the symlinks in `$HOME` but leaves the repo alone, which
is the way back out.

## Where things are

The interesting parts are the agent config in `agents/.config/agents` (pi
extensions, skills, prompts), the Neovim setup in `nvim/.config/nvim` (it has its
own README), and `common/bin` for the scripts on `$PATH`. Machine provisioning
lives in `install/`, which is playbooks rather than a Stow package.

Secrets are deliberately out of the repo: the password store lives in
`~/.password-store`, and the agent's `auth.json` and session history are
gitignored. `AGENTS.md` at the repo root has the details for coding agents.

The vim config is older and self-contained: `vim/.config/vim/vimrc` plus
`plugins/`, with vim-plug fetching everything into the gitignored `plugged/`
directory. Neovim does the same with the built-in `vim.pack`.
