# ~/.profile: executed by login shells (sh, dash, mksh, bash)
# add environment settings below

umask 0022

# if bash(1) is detected
if [ -n "$BASH_VERSION" ]; then
    [ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"
fi

# load user's private bin directories
[ -d "$HOME/.local/bin" ] && PATH="$HOME/.local/bin:$PATH"
[ -d "$HOME/bin" ] && PATH="$HOME/bin:$PATH"

export PATH
