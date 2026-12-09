#!/bin/sh
f=/run/kpxc-stash/$(id -u)
if [ -r "$f" ]; then
    keepassxc --pw-stdin /home/deppie/Sync/PwManage.kdbx < "$f" &
    sleep 2
    rm -f "$f"
else
    keepassxc /home/deppie/PwManage.kdbx &
fi
