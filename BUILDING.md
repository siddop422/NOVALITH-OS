# Building NovalithOS

This builds a real live operating-system ISO using Debian Live's `live-build`. It does not compile a new Linux kernel from source; it assembles a Debian-based system with NovalithOS configuration.

## Recommended: GitHub Actions

On every push to `main`, GitHub Actions installs the build tools, runs `scripts/build-iso.sh`, checks the ISO boot catalogue and uploads:

- `NovalithOS-0.1.0-amd64.iso`
- `NovalithOS-0.1.0-amd64.iso.sha256`

To start a manual build, open **Actions → Build NovalithOS ISO → Run workflow**. Download the artifact from a successful run.

## Local build from Windows 11

A Linux environment is required. On Windows 11, install WSL2 and Debian:

```powershell
wsl --install -d Debian
```

Open the Debian terminal and install the build tools:

```bash
sudo apt update
sudo apt install -y git live-build debootstrap xorriso squashfs-tools \
  grub-pc-bin grub-efi-amd64-bin grub-efi-ia32-bin dosfstools mtools \
  isolinux syslinux-common rsync ca-certificates
```

Clone and build:

```bash
git clone https://github.com/siddop422/NOVALITH-OS.git
cd NOVALITH-OS
sudo ./scripts/build-iso.sh
```

The version is read from the root `VERSION` file. The ISO and checksum are written to the repository root as `NovalithOS-VERSION-amd64.iso` and its `.sha256` file.

## Disk and memory warning

A live image build downloads and unpacks many packages. Allow at least 20 GB of free disk space (preferably more), and expect the build to be slow on a 4 GB RAM laptop. Do not build on a nearly full Windows system drive. GitHub Actions is recommended for this hardware.

## How the build works

- `auto/config` pins the build to Debian stable codename `trixie`, architecture `amd64`, XFCE and an ISO-hybrid image with BIOS/UEFI GRUB.
- `config/package-lists/novalith.list.chroot` defines the software installed in the live system.
- `scripts/prepare-config.sh` generates NovalithOS wallpapers, desktop launchers, system identity and the Calamares branding hook.
- `config/includes.chroot/` and `config/hooks/normal/` are generated from that script before the build.
- `scripts/build-iso.sh` runs `lb config` and `lb build`, then renames and hashes the generated ISO.
- `.github/workflows/build-iso.yml` automates the same process and stores the output as a workflow artifact.

## Clean rebuild

```bash
sudo lb clean --purge
sudo ./scripts/build-iso.sh
```

## Troubleshooting

- **Not running as root:** use `sudo`.
- **No space left on device:** free disk space; live-build needs a large temporary chroot and package cache.
- **Package not found:** check the suite and archive areas in `auto/config`.
- **Mirror/network failure:** retry on a stable connection.
- **Calamares diagnostics:** boot the live session and run `calamares -d` in a terminal.

Never flash an ISO to a USB drive containing data you need. Image-writing tools overwrite the selected drive.
