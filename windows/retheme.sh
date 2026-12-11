#!/usr/bin/env bash
# usage: retheme.sh [image]  -> regenerates WezTerm, nvim, YASB colours
img="${1:-/mnt/c/Users/frase/Downloads/colorful-planets.jpg}"
matugen -c ~/.dotfiles/windows/matugen/config.toml -m dark --source-color-index 0 image "$img"
