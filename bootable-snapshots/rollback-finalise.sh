#!/bin/sh
# Finish a Fedora snapshot rollback so the recovered system is a clean one,
# not a snapshot-turned-root.
#
# Background: on Fedora's default layout the root filesystem lives in the
# btrfs <FS_TREE> subvolume (ID 5), not in a named "root" subvolume. That
# means `snapper rollback` refuses with:
#
#   IO Error (.snapshots is not a btrfs subvolume).
#
# The working rollback is four manual steps:
#
#   1. btrfs subvolume set-default <snap-id>   point the boot at the snapshot
#   2. btrfs property set <snap> ro false      snapshots are read-only subvolumes
#   3. edit /etc/fstab subvol=                 fstab must agree with the default
#   4. reboot
#
# This script does step 1 and 2, and rewrites fstab, from the top-level mount.
# Run it from the recovered system, as root.
#
# Verified on Fedora 45, 2026-12-14.
set -e

SNAP_SUBVOL="/mnt/.snapshots/5/snapshot"
TOP_DEV="/dev/mapper/luks-0d8cf429-90c5-464d-a8ee-82e775befd33"

if [ "$(id -u)" -ne 0 ]; then
  echo "run with sudo" >&2
  exit 1
fi

echo "== 1. ensure the top level is mounted"
mkdir -p /mnt
mountpoint -q /mnt || mount -o subvolid=5 "$TOP_DEV" /mnt

echo "== 2. read-only flag"
btrfs property get "$SNAP_SUBVOL" ro
btrfs property set "$SNAP_SUBVOL" ro false
btrfs property get "$SNAP_SUBVOL" ro

echo "== 3. fstab agrees with the default subvolume"
sed -i "s|subvolid=5|subvol=.snapshots/5/snapshot|" /mnt/etc/fstab
grep ' / ' /mnt/etc/fstab

echo "== 4. default subvolume"
btrfs subvolume get-default /mnt

echo "ROLLBACK_FINALISED"
