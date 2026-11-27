#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

# Generate the files that live-build copies into the live root filesystem.
mkdir -p \
  config/includes.chroot/etc/skel/Desktop \
  config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml \
  config/includes.chroot/etc/lightdm \
  config/includes.chroot/usr/share/backgrounds/novalith \
  config/includes.chroot/usr/share/pixmaps \
  config/includes.chroot/usr/share/applications \
  config/includes.chroot/usr/local/bin \
  config/hooks/normal

cat > config/includes.chroot/etc/os-release <<'OS_RELEASE'
NAME="NovalithOS"
PRETTY_NAME="NovalithOS 0.1.0 (based on Debian GNU/Linux 13)"
ID=novalith
ID_LIKE=debian
VERSION_ID="0.1.0"
VERSION="0.1.0 (Trixie)"
VERSION_CODENAME=trixie
DEBIAN_CODENAME=trixie
HOME_URL="https://github.com/siddop422/NOVALITH-OS"
SUPPORT_URL="https://github.com/siddop422/NOVALITH-OS/issues"
BUG_REPORT_URL="https://github.com/siddop422/NOVALITH-OS/issues"
OS_RELEASE

printf 'novalith\n' > config/includes.chroot/etc/hostname
cat > config/includes.chroot/etc/issue <<'ISSUE'
NovalithOS 0.1.0 \n \l

ISSUE

cat > config/includes.chroot/usr/share/backgrounds/novalith/wallpaper.svg <<'WALLPAPER'
<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080">
 <defs>
  <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#090f20"/><stop offset=".55" stop-color="#111a34"/><stop offset="1" stop-color="#201b42"/></linearGradient>
  <radialGradient id="glow"><stop stop-color="#3879c9" stop-opacity=".42"/><stop offset="1" stop-color="#3879c9" stop-opacity="0"/></radialGradient>
  <linearGradient id="crystal" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#66e2e7"/><stop offset="1" stop-color="#8776ff"/></linearGradient>
 </defs>
 <rect width="1920" height="1080" fill="url(#bg)"/>
 <ellipse cx="1440" cy="490" rx="650" ry="620" fill="url(#glow)"/>
 <g fill="none" stroke="#5d79bc" stroke-opacity=".16" stroke-width="2"><path d="M0 840 680 160 1320 800 1920 200M0 970 760 210 1460 910 1920 450"/><circle cx="1430" cy="520" r="370"/><circle cx="1430" cy="520" r="430"/></g>
 <g transform="translate(1110 210)"><path d="M110 0 330 120 330 380 110 500 -110 380 -110 120Z" fill="#17264a" stroke="url(#crystal)" stroke-width="5"/><path d="M-20 120h64l160 260h-64z" fill="#8b83ff" opacity=".92"/><path d="M-20 120h64v260h-64zM140 120h64v260h-64z" fill="#60dce8"/></g>
 <g fill="#eaf4ff" font-family="Inter,Segoe UI,Arial,sans-serif"><text x="130" y="430" font-size="104" font-weight="700" letter-spacing="9">NOVALITH</text><text x="138" y="510" font-size="34" letter-spacing="7" fill="#9eb6de">A NEW FOUNDATION</text><text x="138" y="590" font-size="24" fill="#7892bd">LIGHTWEIGHT  •  OPEN  •  INDEPENDENT</text></g>
</svg>
WALLPAPER

cat > config/includes.chroot/usr/share/pixmaps/novalith-logo.svg <<'LOGO'
<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
 <defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#64e4e8"/><stop offset="1" stop-color="#8c79ff"/></linearGradient></defs>
 <rect x="20" y="20" width="472" height="472" rx="112" fill="#0d1730"/>
 <path d="M256 55 432 157v198L256 457 80 355V157Z" fill="#17294e" stroke="url(#g)" stroke-width="12"/>
 <path d="M155 153h58l145 206h-58z" fill="#8d80ff"/>
 <path d="M155 153h58v206h-58zM299 153h58v206h-58z" fill="#65e1e8"/>
</svg>
LOGO

cat > config/includes.chroot/usr/local/bin/novalith-installer <<'INSTALLER'
#!/bin/sh
set -eu
# Uses Debian's Calamares integration. No disk is selected automatically.
if [ -x /usr/bin/calamares-install-debian ]; then
    exec /usr/bin/calamares-install-debian "$@"
fi
if command -v calamares >/dev/null 2>&1; then
    if [ "$(id -u)" -eq 0 ]; then exec calamares "$@"; fi
    if command -v pkexec >/dev/null 2>&1; then exec pkexec calamares "$@"; fi
fi
printf '%s\n' "NovalithOS installer is unavailable in this live image." >&2
exit 1
INSTALLER
chmod 0755 config/includes.chroot/usr/local/bin/novalith-installer

cat > config/includes.chroot/usr/share/applications/novalith-installer.desktop <<'DESKTOP'
[Desktop Entry]
Version=1.0
Type=Application
Name=Install NovalithOS
Comment=Install NovalithOS to a drive you choose
Exec=novalith-installer
Icon=/usr/share/pixmaps/novalith-logo.svg
Terminal=false
Categories=System;
StartupNotify=true
DESKTOP
cp config/includes.chroot/usr/share/applications/novalith-installer.desktop config/includes.chroot/etc/skel/Desktop/Install_NovalithOS.desktop
chmod 0755 config/includes.chroot/etc/skel/Desktop/Install_NovalithOS.desktop

cat > config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf <<'GREETER'
[greeter]
background=#0b1225
theme-name=Greybird-dark
icon-theme-name=Adwaita
font-name=Sans 10
indicators=~host;~spacer;~clock;~spacer;~session;~a11y;~power
GREETER

cat > config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xsettings.xml <<'XSETTINGS'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xsettings" version="1.0">
 <property name="Net" type="empty"><property name="ThemeName" type="string" value="Greybird-dark"/><property name="IconThemeName" type="string" value="Adwaita"/></property>
 <property name="Gtk" type="empty"><property name="FontName" type="string" value="Sans 10"/><property name="CursorThemeName" type="string" value="Adwaita"/></property>
</channel>
XSETTINGS

cat > config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml <<'DESKTOP_CONFIG'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
 <property name="backdrop" type="empty">
  <property name="screen0" type="empty">
   <property name="monitor0" type="empty">
    <property name="workspace0" type="empty">
     <property name="last-image" type="string" value="/usr/share/backgrounds/novalith/wallpaper.svg"/>
     <property name="image-style" type="int" value="5"/>
    </property>
   </property>
  </property>
 </property>
</channel>
DESKTOP_CONFIG

cat > config/hooks/normal/0100-novalith-branding.hook.chroot <<'HOOK'
#!/bin/sh
set -eu

# Retain Debian's tested Calamares module sequence and helper scripts, but
# give the installer NovalithOS labels and its own artwork.
if [ -f /etc/calamares/settings.conf ] && [ -d /etc/calamares/branding/debian ]; then
    mkdir -p /etc/calamares/branding
    rm -rf /etc/calamares/branding/novalith
    cp -a /etc/calamares/branding/debian /etc/calamares/branding/novalith

    sed -i -e 's/Debian GNU\/Linux/NovalithOS/g' -e 's/Debian/NovalithOS/g' \
        /etc/calamares/branding/novalith/branding.desc
    if [ -f /etc/calamares/branding/novalith/show.qml ]; then
        sed -i -e 's/Debian GNU\/Linux/NovalithOS/g' -e 's/Debian/NovalithOS/g' \
            /etc/calamares/branding/novalith/show.qml
    fi
    sed -i -e 's/^branding: debian$/branding: novalith/' \
           -e 's/^prompt-install: false$/prompt-install: true/' \
        /etc/calamares/settings.conf

    # Generate branded PNG images with Python's standard library only.
    python3 - <<'PY'
import math, os, struct, zlib
out = "/etc/calamares/branding/novalith"

def inside(x, y, p):
    c = False
    j = len(p) - 1
    for i in range(len(p)):
        xi, yi = p[i]; xj, yj = p[j]
        if ((yi > y) != (yj > y)) and x < (xj-xi) * (y-yi) / ((yj-yi) or 1e-9) + xi:
            c = not c
        j = i
    return c

def write_png(path, w, h, welcome=False):
    if welcome:
        cx, cy, s = int(w*.76), int(h*.50), min(w,h)*.48
    else:
        cx, cy, s = w//2, h//2, min(w,h)*.72
    def polygon(points):
        return [(cx+px*s, cy+py*s) for px,py in points]
    left = polygon([(-.34,-.48),(-.16,-.48),(-.16,.48),(-.34,.48)])
    diagonal = polygon([(-.30,-.48),(-.12,-.48),(.34,.48),(.16,.48)])
    right = polygon([(.16,-.48),(.34,-.48),(.34,.48),(.16,.48)])
    outer = polygon([(-.52,-.58),(0,-.88),(.52,-.58),(.52,.58),(0,.88),(-.52,.58)])
    inner = polygon([(-.43,-.49),(0,-.74),(.43,-.49),(.43,.49),(0,.74),(-.43,.49)])
    rows = bytearray()
    for y in range(h):
        rows.append(0)
        for x in range(w):
            t=x/max(1,w-1); v=y/max(1,h-1)
            r=int(9+12*t+3*v); g=int(16+8*t+4*v); b=int(34+28*t+18*v)
            nx=(x-cx)/max(1,s*1.5); ny=(y-cy)/max(1,s*1.5)
            glow=max(0.0,1.0-math.sqrt(nx*nx+ny*ny))*.22
            r+=int(16*glow); g+=int(75*glow); b+=int(120*glow)
            if inside(x,y,outer) and not inside(x,y,inner): r,g,b=60,111,171
            if inside(x,y,left) or inside(x,y,right): r,g,b=91,222,230
            if inside(x,y,diagonal): r,g,b=142,126,255
            rows.extend((min(255,r),min(255,g),min(255,b)))
    def chunk(kind,data):
        return struct.pack(">I",len(data))+kind+data+struct.pack(">I",zlib.crc32(kind+data)&0xffffffff)
    data=b"\x89PNG\r\n\x1a\n"
    data+=chunk(b"IHDR",struct.pack(">IIBBBBB",w,h,8,2,0,0,0))
    data+=chunk(b"IDAT",zlib.compress(bytes(rows),9))
    data+=chunk(b"IEND",b"")
    with open(path,"wb") as f: f.write(data)

write_png(os.path.join(out,"debian-logo.png"),512,512)
write_png(os.path.join(out,"welcome.png"),1440,900,True)
write_png(os.path.join(out,"slide1.png"),1440,900,True)
PY
fi

# Remove Debian-branded desktop entry/autostart supplied by the settings package.
# The Debian helper executable is retained and called by our own launcher.
rm -f /etc/xdg/autostart/calamares-desktop-icon.desktop
rm -f /usr/share/applications/calamares-install-debian.desktop
rm -f /usr/share/pixmaps/install-debian.png

chmod 0755 /usr/local/bin/novalith-installer 2>/dev/null || true
chmod 0755 /etc/skel/Desktop/Install_NovalithOS.desktop
HOOK
chmod 0755 config/hooks/normal/0100-novalith-branding.hook.chroot
