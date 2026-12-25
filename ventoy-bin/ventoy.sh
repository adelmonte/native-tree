#!/bin/sh
# The scripts look for their files where they are started.
case ${0##*/} in
  ventoyweb) script=VentoyWeb.sh ;;
  ventoyplugson) script=VentoyPlugson.sh ;;
  ventoy-persistent) script=CreatePersistentImg.sh ;;
  *) script=Ventoy2Disk.sh ;;
esac
cd /opt/ventoy && exec bash "./$script" "$@"
