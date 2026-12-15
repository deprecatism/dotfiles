#!/usr/bin/env bash

dbus-monitor "interface='org.freedesktop.Notifications'" | grep --line-buffered "member=Notify" | while read; do
    $HOME/scripts/keyboard_blink.sh 3
done
