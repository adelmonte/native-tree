#!/bin/sh
# Options in ~/.config/brave-flags.conf, one to a line, are added to those it is given.
conf=${XDG_CONFIG_HOME:-$HOME/.config}/brave-flags.conf
[ -r "$conf" ] && exec /opt/brave/brave $(grep -v '^#' "$conf") "$@"
exec /opt/brave/brave "$@"
