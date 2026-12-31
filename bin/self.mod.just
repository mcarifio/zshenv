#!/usr/bin/env -S just -f

set quiet
set lazy
set shell := [ "zsh", "-c" ]

recipes: justfile
  just -f {{justfile()}} --list --list-submodules

justfile:
  echo {{justfile()}}

dump: justfile
  just -f {{justfile()}} --evaluate

echo *argv:
  echo "{{argv}}"

