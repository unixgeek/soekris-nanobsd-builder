#!/bin/bash

set -eo pipefail

if [ $# -ne 1 ]; then
  echo "usage: $(basename "${0}") FREEBSD_RELEASE"
  exit 1
fi
FREEBSD_RELEASE="${1}"
# todo maybe set the version in setup-environment.sh as part of this run.

BASE_URL="https://download.freebsd.org/releases/VM-IMAGES/${FREEBSD_RELEASE}-RELEASE/amd64/Latest"
ARTIFACT="FreeBSD-${FREEBSD_RELEASE}-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2.xz"
curl --progress-bar "${BASE_URL}/${ARTIFACT}" | xz --decompress > freebsd.qcow2

qemu-img resize freebsd.qcow2 +20G

virt-install \
    --name nanobsd-builder \
    --cpu host \
    --memory 8192 \
    --vcpus 4 \
    --os-variant freebsd14.2 \
    --graphics none \
    --video none \
    --serial pty \
    --console pty,target_type=serial \
    --disk path="$(pwd)"/freebsd.qcow2 \
    --import
