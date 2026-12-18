#!/bin/sh
# Make the GRUB menu visible so the snapshot submenu is reachable at boot.
#
# Fedora hides the menu whenever the last boot succeeded (menu_auto_hide=1).
# That is exactly the state a healthy machine is in, so the one time you need
# the snapshot submenu is the one time you cannot see it.
#
# Unsetting menu_auto_hide alone is NOT enough: GRUB_TIMEOUT_STYLE=hidden in
# /etc/default/grub keeps it suppressed. Both have to change.
#
# Verified on Fedora 45, 2026-12-14.
set -e

if [ "$(id -u)" -ne 0 ]; then
  echo "run with sudo" >&2
  exit 1
fi

echo "== before"
grep -E '^GRUB_TIMEOUT' /etc/default/grub || true
grub2-editenv - list | grep -E 'menu_auto_hide|menu_show_once' || true

echo "== applying"
grub2-editenv - unset menu_auto_hide
sed -i 's/^GRUB_TIMEOUT=.*/GRUB_TIMEOUT=10/' /etc/default/grub
if grep -q '^GRUB_TIMEOUT_STYLE=' /etc/default/grub; then
  sed -i 's/^GRUB_TIMEOUT_STYLE=.*/GRUB_TIMEOUT_STYLE=menu/' /etc/default/grub
else
  echo 'GRUB_TIMEOUT_STYLE=menu' >> /etc/default/grub
fi
grub2-mkconfig -o /boot/grub2/grub.cfg >/var/tmp/mkconfig.log 2>&1

echo "== after"
grep -E '^GRUB_TIMEOUT' /etc/default/grub
grub2-editenv - list | grep -E 'menu_auto_hide|menu_show_once' || echo "menu_auto_hide unset"
echo "GRUB_MENU_OK"
