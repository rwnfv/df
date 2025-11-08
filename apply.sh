#!/bin/bash
# Just copy configs in to place

cp ./kitty.conf ~/.kitty.conf
cp tmux.conf ~/.tmux.conf

mkdir -p ~/.config/

cp -r config_nvim/nvim ~/.config/nvim

mkdir -p ~/.config/ghostty
cp -r ghostty_config ~/.config/ghostty/config
