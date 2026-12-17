# Polar Bear OS

**A custom Arch Linux-based distribution.**

Polar Bear OS is an independent distribution based on Arch Linux and is not affiliated with or endorsed by the Arch Linux project.

Welcome to Polar Bear OS! This project provides a customized Arch Linux experience, distributed in two formats: a bootable installation ISO and a standalone root filesystem archive.

Whether you prefer a straightforward USB installation or a manual installation from an existing Linux environment, this guide will help you get started.

## 📦 Downloads

Polar Bear OS is available in two formats.

| File | Description |
|---|---|
| `polarbearos.iso` | Bootable installation environment |
| `polarbearos-rootfs.tar.xz` | Root filesystem for manual installations |

**Download:** [Polar Bear OS – Internet Archive](https://archive.org/details/polarbearos)

### Which version should I download?

- **ISO:** Recommended for installing Polar Bear OS using a bootable USB drive.
- **Rootfs:** Recommended for manual bare-metal/VM installations, WSL2, and containers.

> [!IMPORTANT]
> These are two different installation methods. The rootfs is not a bootable ISO and cannot be flashed directly onto a USB drive.

---

# 🚀 Installation

## 1. ISO Installation (Recommended)

The ISO provides a bootable Polar Bear OS installation environment.

### Requirements

- USB drive (8 GB or larger recommended).
- Computer capable of booting from USB.
- Polar Bear OS ISO image.
- USB imaging utility.

### Step 1: Download the ISO

1. Visit the [Polar Bear OS Archive.org page](https://archive.org/details/polarbearos).
2. Scroll down to **DOWNLOAD OPTIONS**.
3. Select **ISO IMAGE**.
4. Download `polarbearos.iso`.

Alternatively, download it directly:

[Download polarbearos.iso](https://archive.org/download/polarbearos/polarbearos.iso)

### Step 2: Create a bootable USB

You can use either:

- [Balena Etcher](https://etcher.balena.io/)
- [Rufus](https://rufus.ie/)

1. Insert your USB drive.
2. Open your preferred imaging utility.
3. Select `polarbearos.iso`.
4. Select your USB drive.
5. Start flashing.

> [!WARNING]
> Flashing an ISO erases the selected USB drive. Back up anything important before proceeding.

### Step 3: Boot the installer

1. Safely eject your USB drive.
2. Connect it to the computer you want to install Polar Bear OS on.
3. Open the computer's boot menu.
4. Select your USB drive.
5. Boot into the Polar Bear OS installation environment.

### Step 4: Install Polar Bear OS

Once the installation environment has booted, follow the installation process provided by Polar Bear OS.

After installation completes, reboot your computer and remove the USB drive.

You should now be able to boot into your installed Polar Bear OS system.

---

## 2. Manual Rootfs Installation (Bare Metal / Virtual Machine)

The rootfs archive provides the complete root filesystem for a manual installation.

Unlike the ISO method, this method requires an existing Linux live environment.

### Requirements

- A working Linux live environment (such as the Arch Linux ISO).
- A target disk or virtual disk.
- An EFI System Partition (ESP).
- The Polar Bear OS rootfs archive.
- Internet connection for installing additional packages.

### Step 1: Download the rootfs

Visit the [Polar Bear OS Archive.org page](https://archive.org/details/polarbearos).

Under **DOWNLOAD OPTIONS**, download:

`polarbearos-rootfs.tar.xz`

### Step 2: Partition your disk

Boot into your Linux live environment.

Create two partitions:

| Partition | Recommended size | Format |
|---|---:|---|
| EFI System Partition | 512 MiB | FAT32 |
| Root partition | Remaining space | ext4 |

For UEFI systems, format the partitions:

```bash
mkfs.fat -F32 /dev/EFI_PARTITION
mkfs.ext4 /dev/ROOT_PARTITION
```

Replace the placeholders with your actual partition paths.

### Step 3: Mount the partitions

```bash
mount /dev/ROOT_PARTITION /mnt

mkdir -p /mnt/boot

mount /dev/EFI_PARTITION /mnt/boot
```

### Step 4: Extract the root filesystem

Navigate to the directory containing `polarbearos-rootfs.tar.xz`.

Run:

```bash
tar --numeric-owner -xJpf polarbearos-rootfs.tar.xz -C /mnt
```

This extracts the Polar Bear OS filesystem onto your target partition.

### Step 5: Generate fstab

```bash
genfstab -U /mnt >> /mnt/etc/fstab
```

### Step 6: Enter the installation

```bash
arch-chroot /mnt
```

You are now operating inside the installed Polar Bear OS filesystem.

### Step 7: Install the Linux kernel and firmware

```bash
pacman -Syu linux linux-firmware
```

### Step 8: Configure your system

Configure the following:

- Timezone.
- System locale.
- Hostname.
- Network configuration.
- User accounts and passwords.
- Bootloader.

### Step 9: Configure a bootloader

Install and configure a bootloader such as GRUB or systemd-boot.

Make sure the bootloader points to the correct root partition and supports your installed kernel.

Follow the bootloader's official documentation for configuration.

### Step 10: Reboot

Exit the chroot:

```bash
exit
```

Unmount the partitions:

```bash
umount -R /mnt
```

Reboot:

```bash
reboot
```

Remove the installation media when prompted.

---

## 3. Windows Subsystem for Linux (WSL2)

You can also run Polar Bear OS inside Windows using WSL2.

### Requirements

- Windows with WSL2 support.
- WSL installed and configured.
- `polarbearos-rootfs.tar.xz`.

### Step 1: Import Polar Bear OS

Open PowerShell:

```powershell
wsl --import PolarBearOS C:\PolarBearOS C:\path\to\polarbearos-rootfs.tar.xz
```

Replace the archive path with its actual location.

### Step 2: Launch Polar Bear OS

```powershell
wsl -d PolarBearOS
```

You can now use Polar Bear OS inside your WSL2 terminal.

---

## 4. Docker / Podman

Polar Bear OS can also be imported as a container filesystem.

### Docker

Import the filesystem:

```bash
docker import polarbearos-rootfs.tar.xz polarbearos:latest
```

Run a container:

```bash
docker run -it polarbearos:latest /bin/bash
```

### Podman

Import the filesystem:

```bash
podman import polarbearos-rootfs.tar.xz polarbearos:latest
```

Run a container:

```bash
podman run -it polarbearos:latest /bin/bash
```

> [!NOTE]
> Containers share the host's kernel. They do not boot Polar Bear OS as a standalone operating system.

---

# 🔐 File Verification

SHA-256 checksums allow you to verify that downloaded files match the original releases.

## ISO Verification

**File:** `polarbearos.iso`

**SHA-256:**

```text
2331ab98a9de579f8e8a141217eb9939adb004212ed77329c860d19047710ce4
```

Verify on Linux:

```bash
sha256sum polarbearos.iso
```

Verify on Windows PowerShell:

```powershell
Get-FileHash .\polarbearos.iso -Algorithm SHA256
```

Compare the resulting hash against the expected SHA-256 above.

## Rootfs Verification

**File:** `polarbearos-rootfs.tar.xz`

**Size:** 1.81 GiB (1,944,392,500 bytes)

**SHA-256:**

```text
aabf9d507e67da72d2a315fee610d3ce3a14f77eff1e49c649fd23d54c6ca955
```

Verify on Linux:

```bash
sha256sum polarbearos-rootfs.tar.xz
```

Verify on Windows PowerShell:

```powershell
Get-FileHash .\polarbearos-rootfs.tar.xz -Algorithm SHA256
```

---

# ❓ Frequently Asked Questions

### What's the difference between the ISO and rootfs?

The ISO is a bootable installation environment that you flash onto a USB drive.

The rootfs is a compressed root filesystem that you manually extract onto a prepared partition.

Both can be used to install Polar Bear OS on physical hardware or in a virtual machine.

### Can I flash the rootfs archive onto a USB?

No. The rootfs archive is not a bootable image. Use the ISO for USB installation.

### Can I install Polar Bear OS in a virtual machine?

Yes. You can boot the ISO in a compatible virtual machine or use the manual rootfs installation procedure.

### Can I run Polar Bear OS without installing it?

You can boot the ISO into its installation environment. The exact available live-session features depend on the ISO configuration.

### Can I use the rootfs with Docker?

Yes. Docker and Podman both support importing the rootfs archive.

---

# ⚖️ License

The build files in this repository, including scripts and configuration, are licensed under the GNU General Public License v3.0 (GPLv3).

Bundled Arch Linux packages retain their respective upstream licenses. The SDM Diving photo remains under the photographer's copyright and is not covered by the GPLv3 license for this repository.

---

# 📚 Resources

- **Downloads:** [Internet Archive](https://archive.org/details/polarbearos)
- **Direct ISO download:** [polarbearos.iso](https://archive.org/download/polarbearos/polarbearos.iso)
- **Source code:** [GitHub](https://github.com/sidx1-scratch)

---

<p align="center">
  <strong>🐻 Polar Bear OS</strong><br>
  Built with Arch. Made to be its own thing.
</p>
