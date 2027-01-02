#!/usr/bin/env bash
set -e

echo "===> Angels  6 - WM, IME"
if command -v swaylock &> /dev/null; then
    echo "swaylock detected"
    ln -s `pwd`/swaylock ~/.config/ 2> /dev/null || echo "  swaylock config already linked"
fi
if command -v fuzzel &> /dev/null; then
    echo "fuzzel detected"
    ln -s `pwd`/fuzzel ~/.config/ 2> /dev/null || echo "  fuzzel config already linked"
fi
if command -v waybar &> /dev/null; then
    echo "waybar detected"
    ln -s `pwd`/waybar ~/.config/ 2> /dev/null || echo "  fuzzel config already linked"
fi
if command -v niri &> /dev/null; then
    echo "niri detected"
    rm -rf ~/.config/niri/config.kdl
    mkdir -p ~/.config/niri
    cp `pwd`/niri/config.kdl ~/.config/niri/

    if command -v 1password &> /dev/null; then
        echo "  -- 1password detected"
        sed -i 's#//1password: ##g' ~/.config/niri/config.kdl
    fi
    HOSTNAME=$(hostname)
    if [[ $HOSTNAME == "Z13" ]]; then
        echo "  -- Z13 detected"
        sed -i 's#//Z13: ##g' ~/.config/niri/config.kdl
    fi
    if [[ $HOSTNAME == "P14S" ]]; then
        echo "  -- Z13 detected"
        sed -i 's#//P14S: ##g' ~/.config/niri/config.kdl
    fi
    ln -s `pwd`/xdg-desktop-portal ~/.config/ 2> /dev/null || echo "  xdg-desktop-portal config already linked"
    ln -s `pwd`/bar-rs ~/.config/ 2> /dev/null || echo "  bar-rs config already linked"
fi
if command -v qtile &> /dev/null; then
    echo "qtile detected"
    ln -s `pwd`/qtile ~/.config/ 2> /dev/null || echo "  qtile config already linked"
fi
if command -v leftwm &> /dev/null; then
    echo "leftwm detected"
    ln -s `pwd`/leftwm ~/.config/ 2> /dev/null || echo "  leftwm config already linked"
    echo "leftwm > /tmp/leftwm.log 2> /tmp/leftwm.err.log" > ~/.xinitrc
fi

curl -fsSL https://raw.githubusercontent.com/rime/plum/master/rime-install | bash -s -- array
curl -fsSL https://raw.githubusercontent.com/rime/plum/master/rime-install | bash -s -- sdadonkey/rime-english
mkdir -p ~/.config/ibus/rime/
ln -s rime.default.yaml ~/.config/ibus/rime/default.customyaml 2> /dev/null || echo "  rime config already linked"
mkdir -p ~/.config/fcitx5/rime/
ln -s rime.default.yaml ~/.config/fcitx5/rime/default.custom.yaml 2> /dev/null || echo "  rime config already linked"
ln -s fcitx5_profile ~/.config/fcitx5/profile 2> /dev/null || echo "  fcitx5 config already linked"

mkdir -p ~/.config/rofi
ln config.rasi ~/.config/rofi/config.rasi 2> /dev/null || echo "  rofi config already linked"
