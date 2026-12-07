# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
  PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
  for rc in ~/.bashrc.d/*; do
    if [ -f "$rc" ]; then
      . "$rc"
    fi
  done
fi

# Safely source Cargo if it exists
if [ -f "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi

# Safely initialize Zoxide if installed
if command -v zoxide &>/dev/null; then
  eval "$(zoxide init bash --cmd z)"
fi

export IGNOREEOF=2

# Auto-start or attach to tmux
# The "if" statement ensures we don't try to launch tmux if we are ALREADY inside tmux.
if [ -z "$TMUX" ] && ! tmux ls 2>/dev/null | grep -q "(attached)"; then
  tmux a || tmux
fi

