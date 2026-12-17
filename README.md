# Polar-Bear-OS
## Polar Bear OS Rootfs (`polarbearos-rootfs.tar.xz`)

This release provides the Polar Bear OS root filesystem archive (`.tar.xz`) for manual bare-metal/VM installations, WSL2, and containers.

> **Note:** This is a root filesystem tarball (`rootfs`), **not** a bootable live `.iso`. Do not flash this file to a USB drive with Balena Etcher or Rufus.

### File Verification
* **File:** `polarbearos-rootfs.tar.xz`
* **Size:** `1.81 GiB` (`1,944,392,500` bytes)
* **SHA-256:**
  ```text
  aabf9d507e67da72d2a315fee610d3ce3a14f77eff1e49c649fd23d54c6ca955
  ```

---

### Quick Start

#### 1. Bare-Metal / VM Installation (via Arch Live ISO)
1. Boot into an existing Linux live environment and partition/format your target drive (mount root to `/mnt` and EFI to `/mnt/boot`).
2. Extract the rootfs onto your mounted partition:
   ```bash
   tar --numeric-owner -xJpf polarbearos-rootfs.tar.xz -C /mnt
   ```
3. Generate `fstab`, enter `arch-chroot`, install the Linux kernel, and configure your bootloader:
   ```bash
   genfstab -U /mnt >> /mnt/etc/fstab
   arch-chroot /mnt
   pacman -Sy linux linux-firmware
   # Install and configure GRUB or systemd-boot, then exit and reboot
   ```

#### 2. Windows Subsystem for Linux (WSL2)
```powershell
wsl --import PolarBearOS C:\PolarBearOS polarbearos-rootfs.tar.xz
wsl -d PolarBearOS
```

#### 3. Docker / Podman
```bash
docker import polarbearos-rootfs.tar.xz polarbearos:latest
docker run -it polarbearos:latest /bin/bash
```

