#!/bin/sh
# Options in ~/.config/chrome-beta-flags.conf, one to a line, are added to those it is given.
conf=${XDG_CONFIG_HOME:-$HOME/.config}/chrome-beta-flags.conf
[ -r "$conf" ] && exec /opt/google/chrome-beta/google-chrome-beta $(grep -v '^#' "$conf") "$@"
exec /opt/google/chrome-beta/google-chrome-beta "$@"
