#!/bin/sh -ex

# Install source distribution.
# todo version as arg
fetch -o - https://download.freebsd.org/releases/amd64/amd64/14.4-RELEASE/src.txz | tar -x -J -C / -f -

# System automatically applies updates at first boot, but that is before the source distribution is installed, so
# we need to update that.
env PAGER=cat freebsd-update --not-running-from-cron fetch
if freebsd-update updatesready; then
    freebsd-update install
fi;
