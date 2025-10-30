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
IMAGE_INSTALL:append = " kernel-module-rtl8188eu \
                         linux-firmware \
                         dhcpcd \
                         iw \
                         wpa-supplicant \
                         opkg \
                         wireless-regdb-static "

KERNEL_MODULE_AUTOLOAD:append = " \
    rtl8188eu \
    "
IMAGE_ROOTFS_MAXSIZE = "2097152"
