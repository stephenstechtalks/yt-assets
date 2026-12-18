#!/bin/sh
# Force a 1920x1080 display mode in a GNOME session, for recording.
# Run as the logged-in user, not with sudo: it talks to the user's session bus.
#
# Verified on Fedora 45 with QXL video. The monitor name and mode string come
# from Mutter's own state; query them first if your hardware differs:
#   gdbus call --session --dest org.gnome.Mutter.DisplayConfig \
#     --object-path /org/gnome/Mutter/DisplayConfig \
#     --method org.gnome.Mutter.DisplayConfig.GetCurrentState
export XDG_RUNTIME_DIR=/run/user/$(id -u)
export DBUS_SESSION_BUS_ADDRESS=unix:path=$XDG_RUNTIME_DIR/bus
gdbus call --session --dest org.gnome.Mutter.DisplayConfig \
  --object-path /org/gnome/Mutter/DisplayConfig \
  --method org.gnome.Mutter.DisplayConfig.ApplyMonitorsConfig \
  1 1 "[(0, 0, 1.0, 0, true, [('Virtual-1', '1920x1080@60.000', @a{sv} {})])]" "{}"
