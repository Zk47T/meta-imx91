inherit extrausers

PASSWD = "\$5\$y9Aeg5ctwntRHo/g\$CAKtoTfQg7VPGfVAMGo5ZG/0GJLn3AD0JdoQ.i0dDFC"
EXTRA_USERS_PARAMS = "\
    usermod -p '${PASSWD}' root; \
    "

IMAGE_FEATURES:remove = "ssh-server-dropbear"
IMAGE_FEATURES:append = " ssh-server-openssh"
PACKAGE_EXCLUDE += "linux-firmware-addons-bcm43xx"

IMAGE_INSTALL:append = " \
    python3-jinja2 \
    dhcpcd \
    iproute2 \
    iputils \
    "

PACKAGECONFIG:append = " rdp"

DEPENDS += "freerdp libxshmfence"
EXTRA_OEMESON += "-Dbackend-rdp=true"

EXTRA_OEMESON:append = " -Ddri3=false"

IMAGE_INSTALL:append = " xrdp xorgxrdp"

# GUI session + Xorg server + XRDP glue + essentials
IMAGE_INSTALL:append = " \
  packagegroup-core-x11 \
  packagegroup-core-x11-sato \
  packagegroup-core-x11-xserver \
  matchbox-session-sato \
  xserver-xorg \
  xauth dbus-x11 xterm \
"