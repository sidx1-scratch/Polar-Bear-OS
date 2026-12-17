# Polar Bear OS

Polar Bear OS is an Arch-based distribution built around a keyboard-first KDE
Plasma desktop. It is not a reskin of Arch with a different wallpaper: the
launcher, the system commands, the installer and the recovery stories are
designed together so a person can use the machine without reaching for a mouse.

**Version 1.0 — Aurora**

## What makes it different

- **The radial launcher.** `Meta + Space` opens a full-screen radial search.
  Type, use the arrow keys, press Enter. There is no permanent application
  grid to maintain.
- **The Polar Hub.** `Meta + Shift + Space` shows memory, disk, load, updates
  and uptime together with the actions people actually need.
- **One update command.** `polarbear update` covers pacman, Flatpak and AUR
  packages, then refreshes the update counter.
- **A doctor, not a log file.** `polarbear doctor` checks services, storage,
  network, boot, packages and security and explains what it finds.
- **Snapshots that are discoverable.** `polarbear snapshot` wraps snapper with
  commands a person can remember.
- **A guided installer.** `polarbear install` is a dialog-based TUI that
  supports UEFI and BIOS, ext4 and btrfs, optional LUKS, and systemd-boot or
  GRUB.
- **A local package repository.** The Polar Bear packages ship on the ISO and
  are installed from a local repo, so a fresh installation is not dependent on
  a private server.

## Requirements

- x86_64 machine, 2 GB RAM minimum (4 GB recommended), 20 GB disk
- UEFI or BIOS
- Internet access for installation and updates

## Install

Boot the ISO, then either press **Install Polar Bear OS** in the welcome
window or run:

```sh
polarbear install
```

The installer is intentionally explicit: it shows the plan, asks for
confirmation, and writes a log to `/var/log/polarbear/install.log`.

## After installation

```sh
polarbear update          # update everything
polarbear doctor          # check the system
polarbear keys            # keyboard map
polarbear snapshot create "before a big upgrade"
```

## Documentation

- [Installation](INSTALL.md)
- [Keyboard](KEYBOARD.md)
- [Recovery](RECOVERY.md)
- [Philosophy](PHILOSOPHY.md)

## License

Polar Bear OS code is GPL-3.0-or-later. Artwork is original to this project.
Arch Linux, KDE Plasma and all packaged software keep their own licenses.
