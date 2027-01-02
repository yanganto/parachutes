#!/usr/bin/env sh

echo "===> Angels 10 - Setup Z shell and utils"

rm -rf ~/.zshrc
cp zshrc ~/.zshrc
if command -v niri &> /dev/null; then
    echo "niri detected"
    echo "export XDG_CURRENT_DESKTOP=niri" >> ~/.zshrc 
    echo "export XDG_SESSION_TYPE=wayland" >> ~/.zshrc 
    echo "alias start-niri=\"systemctl start --user niri.service\"" >> ~/.zshrc 
fi

if command -v fzf &> /dev/null; then
    echo "fzf detected"
    ln fzf.zsh ~/.fzf.zsh
fi

if command -v zoxide &> /dev/null; then
    echo "zoxide detected"
    zoxide init zsh > ~/.zoxide.zsh
fi
if command -v mcfly &> /dev/null; then
    echo "mcfly detected"
    mcfly init zsh > ~/.mcfly.zsh
fi
if command -v hyfetch &> /dev/null; then
    echo "hyfetch  detected"
    ln hyfetch.json ~/.config/hyfetch.json
fi

mkdir -p ~/.usr/bin
ln ./bin/monitor ~/.usr/bin/monitor
ln ./bin/move ~/.usr/bin/move
