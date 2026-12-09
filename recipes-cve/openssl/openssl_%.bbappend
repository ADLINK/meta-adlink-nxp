# CVE fixes for openssl 3.5.6 (oe-core 42fa856a, wrynose). Upstream fixed them in later
# 3.5.x releases, and oe-core wrynose has since upgraded openssl to 3.5.9.
# Remove each patch when openssl reaches the release that contains it, otherwise
# do_patch fails.
#
# All four are backports of the upstream 3.5 branch fixes (see the patch headers):
# CVE-2026-45446 (3.5.7), also needed by the CVE-2026-75803 fix
# CVE-2026-75803 (3.5.8)
# CVE-2026-63073 (3.5.8)
# CVE-2026-34182 (3.5.7)
#
# Applied to the target openssl only: the issues are in the library used on the device.
# Leaving openssl-native unchanged avoids rebuilding every recipe that uses it.
FILESEXTRAPATHS:prepend := "${THISDIR}/openssl:"

SRC_URI:append:class-target = " \
    file://0001-CVE-2026-45446.patch \
    file://0002-CVE-2026-75803.patch \
    file://0003-CVE-2026-63073.patch \
    file://0004-CVE-2026-34182.patch \
"
