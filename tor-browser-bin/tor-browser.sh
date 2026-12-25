#!/bin/sh
# Tor Browser keeps its settings beside itself, so everyone has a copy of their
# own; that copy updates itself from then on.
set -e
dir=${XDG_DATA_HOME:-$HOME/.local/share}/tor-browser
if [ ! -x "$dir/Browser/start-tor-browser" ]; then
  mkdir -p "$dir"
  cp -a /opt/tor-browser/. "$dir/"
fi
exec "$dir/Browser/start-tor-browser" "$@"
