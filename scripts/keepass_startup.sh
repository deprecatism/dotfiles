#!/bin/sh
f=/run/kpxc-stash/$(id -u)
if [ -r "$f" ]; then
    keepassxc --pw-stdin $HOME/Sync/PwManage.kdbx < "$f" &
    sleep 2
    rm -f "$f"
else
    keepassxc $HOME/PwManage.kdbx &
fi
