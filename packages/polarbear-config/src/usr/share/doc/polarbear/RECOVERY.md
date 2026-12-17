# Recovery

## The system boots to a black screen

1. Switch to a TTY with `Ctrl + Alt + F3`.
2. Log in.
3. Run `polarbear doctor`.
4. Check the journal:

```sh
journalctl -b -p err
journalctl -b -u sddm
```

If the session is the problem, install a fallback and try again:

```sh
sudo pacman -S plasma-x11-session
```

Plasma 6.8 is Wayland-first. On very old GPUs, add `nomodeset` to the kernel
command line temporarily.

## The system does not boot at all

Boot the Polar Bear ISO. It contains the same tools as the installed system.

```sh
# Find the root partition
lsblk -f

# btrfs
sudo mount -o subvol=@ /dev/nvme0n1p2 /mnt
sudo mount /dev/nvme0n1p1 /mnt/boot
sudo arch-chroot /mnt
```

Then repair the boot loader:

```sh
# systemd-boot
bootctl install
mkinitcpio -P

# GRUB (UEFI)
grub-install --target=x86_64-efi --efi-directory=/boot --bootloader-id=PolarBear
grub-mkconfig -o /boot/grub/grub.cfg
```

## Snapshots

On btrfs, Polar Bear OS configures snapper with daily and weekly timeline
snapshots. Manual snapshots are one command:

```sh
polarbear snapshot create "before the upgrade"
polarbear snapshot list
polarbear snapshot rollback 42
```

A rollback is staged and completed on the next boot. Your home directory is
not rolled back.

## Pacman is broken

```sh
sudo pacman -Syu --overwrite '*'
sudo pacman -Dk
sudo pacman -S filesystem pacman
```

If the local Polar Bear repository is damaged, the packages are also installed
in `/var/cache/polarbear/repo`; rebuild the database with:

```sh
sudo repo-add /var/cache/polarbear/repo/x86_64/polarbear.db.tar.zst \
  /var/cache/polarbear/repo/x86_64/*.pkg.tar.zst
```

## Passwords

```sh
passwd                  # your password
sudo passwd root        # root password
```

The live ISO creates a user named `polar` with password `polar` and
passwordless sudo. The installed system does not: the user you create in the
installer is a normal sudo user.

## Logs worth reading

| Path | Contents |
| --- | --- |
| `/var/log/polarbear/install.log` | installer transcript |
| `/var/log/polarbear/update.log` | system updates |
| `~/.local/state/polarbear/first-login.log` | first-login setup |
| `journalctl -b` | current boot |
| `journalctl -b -1` | previous boot |
