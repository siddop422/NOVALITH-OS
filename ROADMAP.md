# NovalithOS roadmap

The boxes below track project work. A checked source/configuration item does not mean that the resulting feature has been validated on physical hardware.

## 0.1 — Bootable live foundation

- [x] Debian 13 stable amd64 base
- [x] XFCE desktop and LightDM
- [x] Debian Live boot configuration
- [x] BIOS/UEFI GRUB configuration
- [x] Common laptop firmware package selection
- [x] Calamares installer package and NovalithOS branding hook
- [x] GitHub Actions ISO workflow and checksum step
- [ ] Successful ISO build and artifact
- [ ] QEMU boot test
- [ ] Physical test on Intel Celeron N4020 / UHD 600 laptop

## 0.2 — Hardware and installation validation

- [ ] Test UEFI boot and legacy BIOS boot
- [ ] Test Intel UHD 600 graphics acceleration and video playback
- [ ] Identify the exact Wi-Fi/Bluetooth chipset and test it
- [ ] Test sound, microphone, brightness keys, touchpad and suspend
- [ ] Test Calamares installation to a spare USB target
- [ ] Test installation to a spare SSD without touching an existing OS
- [ ] Publish verified checksums and release notes

## 0.3 — Persistence and recovery

- [ ] Document and test live USB persistence
- [ ] Add recovery mode and repair documentation
- [ ] Add a system snapshot strategy
- [ ] Add storage-health and disk-space reporting

## 0.4 — Novalith desktop identity

- [ ] Finish a coherent Novalith GTK theme and icon set
- [ ] Create a first-run welcome and setup utility
- [ ] Create a laptop settings hub
- [ ] Improve installer wording and disk-selection safety warnings
- [ ] Add an application catalog based on Debian APT

## 1.0 — Daily-driver candidate

- [ ] Reproducible release builds
- [ ] Security-update and upgrade testing
- [ ] Hardware compatibility matrix
- [ ] Installation, upgrade and rollback test plans
- [ ] Accessibility and localization review
- [ ] Public release with documented known issues

A custom kernel is not a goal by itself. NovalithOS will use Debian's maintained Linux kernel and upstream drivers unless a specific hardware or performance need justifies a small, maintainable patch.
