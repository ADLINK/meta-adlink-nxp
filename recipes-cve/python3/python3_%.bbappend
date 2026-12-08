# CVE fixes for python3 3.14.4 (oe-core 42fa856a, wrynose). Upstream fixed them in later
# 3.14.x releases, and oe-core wrynose has since upgraded python3 to 3.14.10.
# Remove each patch when python3 reaches the release that contains it, otherwise
# do_patch fails.
#
# CVE-2026-19445: backport of the 3.14 branch fix (released in 3.14.8) and of the
# change it was written on top of (gh-149816, released in 3.14.6).
# CVE-2026-115557: backport of the 3.14 branch fix (released in 3.14.10), without its
# test and Windows build files (see "Backport Changes" in the patch).
#
# Applied to the target python3 only: the issues are in the ssl module used on the device.
# Leaving python3-native unchanged avoids rebuilding every recipe that uses it.
FILESEXTRAPATHS:prepend := "${THISDIR}/python3:"

SRC_URI:append:class-target = " \
    file://CVE-2026-19445-0001.patch \
    file://CVE-2026-19445-0002.patch \
    file://CVE-2026-115557.patch \
"
