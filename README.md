# dotfiles-ansible

Sets up Neovim (AstroNvim-based) and tmux on Ubuntu/Debian.

## Usage
```bash
sudo apt install ansible git
git clone <this repo> && cd dotfiles-ansible
ansible-playbook playbook.yml --ask-become-pass              # everything
ansible-playbook playbook.yml --tags tmux                    # or: neovim, packages
ansible-playbook playbook.yml --check --diff --skip-tags packages   # dry run
```

## Layout
- `playbook.yml` – the tasks
- `vars.yml` – paths and the tmux plugin list
- `files/nvim`, `files/tmux` – the configs, symlinked into ~/.config (existing dirs are backed up as *.bak-<timestamp>)
- tmux plugins are cloned from GitHub into ~/.local/share/tmux/plugins; Neovim plugins are restored from `lazy-lock.json`
