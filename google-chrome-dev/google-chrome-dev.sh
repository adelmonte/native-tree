#!/bin/sh
# Options in ~/.config/chrome-dev-flags.conf, one to a line, are added to those it is given.
conf=${XDG_CONFIG_HOME:-$HOME/.config}/chrome-dev-flags.conf
[ -r "$conf" ] && exec /opt/google/chrome-unstable/google-chrome-unstable $(grep -v '^#' "$conf") "$@"
exec /opt/google/chrome-unstable/google-chrome-unstable "$@"
