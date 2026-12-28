#!/usr/bin/env bash

VAL="${1--1}"

case "$VAL" in
  -1|0|1)
    ;;
  *)
    printf 'Error: Invalid argument "%s". Expected:
      0: solid
      1: transparent
     -1: toggle\n' "$1" >&2
    exit 1
    ;;
esac

ASHELL_CONF="$HOME/.config/ashell/config.toml"

if [ ! -f "$ASHELL_CONF" ]; then
  printf 'Error: Config file not found: %s\n' "$ASHELL_CONF" >&2
  exit 1
fi

r='(^surface\s?=\s?)"((solid|transparent))".*$'

if [[ "$VAL" == -1 ]]; then
  CURRENT_APPEARANCE=$(sed -nr "s/$r/\2/p" "$ASHELL_CONF")

  if [[ "$CURRENT_APPEARANCE" == "transparent" ]]; then
    VAL=0 # Set ashell bar as solid
  else
    VAL=1 # Set ashell bar as transparent
  fi
fi

if [[ "$VAL" == 0 ]]; then
  sed -i -r "s/$r/\1\"solid\"/" "$ASHELL_CONF"
elif [[ "$VAL" == 1 ]]; then
  sed -i -r "s/$r/\1\"transparent\"/" "$ASHELL_CONF"
fi
