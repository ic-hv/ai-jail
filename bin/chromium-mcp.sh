#!/bin/sh

DIRNAME=$(dirname $0)

cd $DIRNAME/..
DIRNAME=$(pwd -P)

WORKDIR=$DIRNAME/work

bwrap --ro-bind / / --tmpfs /tmp --dir /tmp/work --bind $WORKDIR /tmp/work --tmpfs /home/heiko --proc /proc --dev /dev --die-with-parent /usr/bin/chromium --remote-debugging-port=9222 --remote-debugging-address=127.0.0.1 --user-data-dir=/tmp/chrome-agent-profile

# Achtung: Mittlerweile ignoriert Chromium "remote-debugging-address" und verwendet immer 127.0.0.1
