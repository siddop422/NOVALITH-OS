# NovalithOS

**A lightweight Linux distribution for older PCs.**

NovalithOS is an independent desktop operating-system project targeting modest x86-64 computers, including Intel Celeron N4020 systems with 4 GB RAM.

> **Development status: early alpha.** The first milestone is a Debian Live-based bootable ISO. It has not yet been validated on physical hardware. Do not install it on a machine containing important data without backups.

## Identity and technical base

- **Name:** NovalithOS
- **Build:** 0.1.0 (development)
- **Architecture:** x86-64 / amd64
- **Base:** Debian 13 (Trixie) stable
- **Desktop:** XFCE 4 with LightDM
- **Installer:** Calamares, with a NovalithOS branding hook
- **License:** GPL-3.0 for original project code; bundled components retain upstream licenses

Debian 13.8 is current stable as of 2026-11-28. See [Debian Releases](https://www.debian.org/releases/) and the [13.8 announcement](https://www.debian.org/News/2026/20261121).

## First milestone

The first ISO build is configured to provide:

- Real Linux kernel, init system, filesystems, networking and hardware drivers from Debian.
- Bootable live desktop that runs from USB without installing to the internal drive.
- XFCE desktop, Thunar file manager, terminal, Mousepad text editor, Firefox ESR, media and image tools.
- NetworkManager, PipeWire, Bluetooth utilities and laptop power management.
- Debian firmware packages for common wireless and graphics hardware.
- Graphical Calamares installer with a confirmation step before installation.
- ISO-hybrid image with GRUB for BIOS and UEFI.
- GitHub Actions workflow that builds the ISO, checks its boot catalogue and uploads the ISO plus SHA-256 checksum.

## What is built by NovalithOS and what is reused?

NovalithOS is a custom Linux distribution, not a new kernel. Reimplementing Linux drivers, memory management, filesystems and networking would make the first release less reliable and would be especially unsuitable for a low-end laptop.

| Layer | Implementation |
|---|---|
| Kernel and drivers | Debian Linux kernel and upstream Linux drivers |
| Boot | GRUB for BIOS and UEFI |
| Base system | Debian 13, systemd and APT |
| Live environment | Debian live-boot and live-config |
| Desktop | XFCE, LightDM and NovalithOS defaults |
| Installer | Calamares with Debian's tested modules, rebranded by this project |
| Original work | Build configuration, package selection, branding, desktop defaults, installer launcher, build scripts and future NovalithOS utilities |

## Versions and direct ISO downloads

Current development version: **v0.1.0 Alpha 1**.

Once the first automated release is published, use these direct downloads:

- [Download NovalithOS v0.1.0 ISO](https://github.com/siddop422/NOVALITH-OS/releases/download/v0.1.0/NovalithOS-0.1.0-amd64.iso)
- [Download SHA-256 checksum](https://github.com/siddop422/NOVALITH-OS/releases/download/v0.1.0/NovalithOS-0.1.0-amd64.iso.sha256)
- [Browse all releases](https://github.com/siddop422/NOVALITH-OS/releases)

The authoritative version number is stored in the root `VERSION` file. After a successful build on `main`, the release workflow downloads that exact build artifact, verifies its checksum, creates a versioned GitHub Release, and attaches the ISO and checksum as separate assets. Releases remain marked as pre-releases until hardware testing is complete. A version that already exists is never overwritten automatically.

Bump `VERSION` using semantic versioning (for example, `0.1.1` or `0.2.0`) when preparing a new release.

## Build and download

The recommended build route is GitHub Actions. Every push to `main` starts the **Build NovalithOS ISO** workflow.

1. Open this repository's **Actions** tab.
2. Select **Build NovalithOS ISO**.
3. Open the latest successful run.
4. Download the `novalithos-iso` artifact.

For a local build, read [BUILDING.md](BUILDING.md). Building locally requires Linux, root privileges, internet access and at least 20 GB of free disk space. GitHub Actions is recommended for a 4 GB RAM laptop.

## Safely try the image

1. Download the ISO and its checksum from a successful workflow run.
2. Verify the checksum.
3. Write the ISO to a spare USB drive with Rufus or balenaEtcher. Writing the image erases the selected USB drive.
4. Boot from that USB and choose the live desktop.
5. Test Wi-Fi, sound, keyboard, touchpad, brightness, suspend and graphics before considering installation.

The live session is designed to run without installing to the internal SSD. The installer changes a disk only after the user selects a target and confirms the installation. Back up important files first.

## Known limitations

- Only amd64 is built.
- This is an early development image, not a production-certified release.
- Hardware support depends on the exact Wi-Fi and Bluetooth chipsets; some devices may need additional firmware.
- Live-session files are not retained after reboot yet. Persistent USB storage is planned.
- Updates use Debian APT repositories. A dedicated NovalithOS update front-end is planned.
- BIOS, UEFI, Secure Boot, installation and hardware support still need real-machine testing.
- No claim is made that an ISO has been built or boot-tested until the Actions run and hardware tests confirm it.

## License

Original NovalithOS project code is released under GPL-3.0. Debian, Linux, XFCE, Calamares and other bundled packages retain their own licenses and copyright notices. See [LICENSE](LICENSE).
