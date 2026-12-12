#!/bin/bash
S=${T:?}
mkdir -p $S/home $S/tmp
exec env -u WAYLAND_DISPLAY DISPLAY=:7 HOME=$S/home USER=qmstest TMPDIR=$S/tmp XDG_CONFIG_HOME=$S/home/.config XDG_DATA_HOME=$S/home/.local/share XDG_CACHE_HOME=$S/home/.cache QT_QPA_PLATFORM=xcb QT_QPA_PLATFORMTHEME=generic LANGUAGE=en /home/oeichler/projects/qmapshack/build/bin/qmapshack -n -d -c $S/test.ini "$@"
