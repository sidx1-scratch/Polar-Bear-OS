# Installing Polar Bear OS

## Before you start

1. Back up anything you cannot lose.
2. Connect to the network. The live session starts NetworkManager; use the
   Plasma network applet or `nmtui`.
3. Decide whether you want ext4 (simple, supported) or btrfs (snapshots,
   compression, recommended).
4. If you want full-disk encryption, have a passphrase ready.

## The guided installer

```sh
polarbear install
```

The installer asks for:

- the target disk (every disk is listed with model, size and current layout)
- the firmware mode (UEFI is detected automatically)
- the root filesystem (ext4 or btrfs)
- optional LUKS encryption
- the boot loader (systemd-boot on UEFI, GRUB on BIOS; GRUB is also offered on
  UEFI for dual-boot systems)
- hostname, timezone, locale and the first user

It then shows a summary. Nothing is written until you confirm. The complete
transcript is saved to `/var/log/polarbear/install.log`.

> **Warning:** installing erases the selected disk. If you need to keep an
> existing operating system, choose manual partitioning from the live desktop
> and install with `archinstall` or the Arch way instead.

## After the first boot

The first login applies the Polar Bear look and feel, creates the standard
folders and opens the welcome window once. The same window is available later
with `polarbear welcome`.

```sh
polarbear update
polarbear doctor
```

## Manual installation

Polar Bear OS is Arch. If you prefer to install it by hand, follow the Arch
Wiki and add the Polar Bear packages from the ISO:

```sh
pacstrap /mnt base linux linux-firmware polarbear-branding polarbear-config \
         polarbear-ui polarbear-installer
```

Then select the Plymouth theme and rebuild the initramfs:

```sh
plymouth-set-default-theme polarbear
mkinitcpio -P
```

## Dual boot

The installer does not shrink existing partitions. Create free space first,
then use manual partitioning. On UEFI, systemd-boot and GRUB both work; GRUB
detects Windows automatically with `os-prober`.
