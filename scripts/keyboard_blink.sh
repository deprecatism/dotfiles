#!/usr/bin/env bash
set -euo pipefail

asusctl leds set high
sleep "$1"
asusctl leds set off
