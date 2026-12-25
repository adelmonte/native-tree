#!/bin/sh
# Options in ~/.config/microsoft-edge-stable-flags.conf, one to a line, are added to those it is given.
conf=${XDG_CONFIG_HOME:-$HOME/.config}/microsoft-edge-stable-flags.conf
[ -r "$conf" ] && exec /opt/microsoft/msedge/microsoft-edge $(grep -v '^#' "$conf") "$@"
exec /opt/microsoft/msedge/microsoft-edge "$@"
