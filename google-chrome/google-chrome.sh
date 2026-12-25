#!/bin/sh
# Options in ~/.config/chrome-flags.conf, one to a line, are added to those it is given.
conf=${XDG_CONFIG_HOME:-$HOME/.config}/chrome-flags.conf
[ -r "$conf" ] && exec /opt/google/chrome/google-chrome $(grep -v '^#' "$conf") "$@"
exec /opt/google/chrome/google-chrome "$@"
