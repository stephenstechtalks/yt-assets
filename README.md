# yt-assets

Assets for [Stephen's Tech Talks](https://www.youtube.com/@stephenstechtalks5377) videos: config files, scripts and hooks that are too long to type on camera.

Everything here is tested on a real system before it appears in a video. Each directory matches a video slug.

## Contents

| Path | Video | What it is |
|---|---|---|
| `bootable-snapshots/snapper.actions` | What breaks bootable snapshots in 2026 | dnf5 actions plugin that creates snapper pre/post snapshots around every package transaction |
| `bootable-snapshots/set-display-mode.sh` | What breaks bootable snapshots in 2026 | Forces a 1920x1080 GNOME display mode for recording |

## Using these files

Raw URLs are stable, so a video description can point straight at a file:

```
https://raw.githubusercontent.com/stephenstechtalks/yt-assets/main/bootable-snapshots/snapper.actions
```

Which makes the on-camera command a single line:

```sh
sudo curl -o /etc/dnf/libdnf5-plugins/actions.d/snapper.actions \
  https://raw.githubusercontent.com/stephenstechtalks/yt-assets/main/bootable-snapshots/snapper.actions
```

## Caveats

- `snapper.actions` is for **dnf5** (Fedora 41 and later). DNF4 used a different plugin.
- `set-display-mode.sh` is verified against QXL video on Fedora 45. Different hardware means a different monitor name and mode string; query Mutter's state first, as the script's header explains.
- These are demonstration assets, not supported packages. Read them before running them.

## Licence

MIT. Use them, change them, no attribution needed.
