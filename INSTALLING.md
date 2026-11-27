# Trying and installing NovalithOS

## Download

Download the `novalithos-iso` artifact from the latest successful **Build NovalithOS ISO** workflow run in the repository's Actions tab.

Verify the ISO checksum in PowerShell:

```powershell
Get-FileHash .\NovalithOS-0.1.0-amd64.iso -Algorithm SHA256
```

Compare it with the accompanying `.sha256` file.

## Make a bootable USB

Use Rufus or balenaEtcher to write the ISO to a spare USB drive. Image-writing erases the selected USB drive. Double-check the selected device before pressing Start or Flash.

## Boot the live desktop

1. Leave the installation USB connected.
2. Restart the laptop and open its one-time boot menu. The key depends on the manufacturer; common keys include F12, F9, Esc and F8.
3. Select the USB drive.
4. Choose the normal live boot entry.
5. Test the desktop without launching the installer.

The live session is intended to run from USB and RAM without installing to the internal SSD. Check Wi-Fi, audio, graphics, keyboard, touchpad, brightness controls and suspend.

## Install to a second USB drive

1. Boot NovalithOS from the first USB drive.
2. Connect a second USB drive with enough capacity.
3. Open **Install NovalithOS**.
4. Carefully identify the destination by its model and capacity.
5. Choose the second USB as the installation target.
6. Review every partition and the final summary before confirming.

The first USB is the live installer; the second USB is the target. Do not select the live installer as the target.

## Install to the internal SSD

Only do this after backing up files and testing the live session. Depending on the partitioning option you choose, Windows and all data on the selected disk may be erased. Review the destination disk and partition plan before confirming.

Keep a Windows recovery USB and a verified data backup until NovalithOS has been tested on your exact laptop. No installer should be treated as risk-free.

## Known first-release limits

This is an early alpha. Firmware availability, Wi-Fi, Bluetooth, brightness keys, sleep and boot modes vary by laptop. The ISO build workflow checks the image structure, but that is not a substitute for testing the image on physical hardware.
