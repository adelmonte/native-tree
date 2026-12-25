#!/bin/sh
# setup-dxvk: puts DXVK into the Wine prefix of WINEPREFIX (~/.wine by default).
# Taking it out again: "wineboot -u" puts Wine's own files back once they are gone.
set -e
prefix=${WINEPREFIX:-$HOME/.wine}
windows=$prefix/drive_c/windows
[ -d "$windows" ] || { echo "No Wine prefix at $prefix: run wineboot first." >&2; exit 1; }
at=/usr/share/dxvk
if [ -d "$windows/syswow64" ]; then
  cp "$at"/x64/*.dll "$windows/system32/"
  cp "$at"/x32/*.dll "$windows/syswow64/"
else
  cp "$at"/x32/*.dll "$windows/system32/"
fi
for f in "$at"/x64/*.dll; do
  WINEPREFIX=$prefix wine reg add 'HKCU\Software\Wine\DllOverrides' /v "$(basename "$f" .dll)" /d native /f
done
