# CVE fixes for python3 3.14.4 (oe-core 42fa856a, wrynose). Upstream fixed them in later
# 3.14.x releases, and oe-core wrynose has since upgraded python3 to 3.14.10.
# Remove these patches when python3 is 3.14.8 or later, otherwise do_patch fails.
#
# CVE-2026-19445: backport of the 3.14 branch fix (released in 3.14.8) and of the
# change it was written on top of (gh-149816, released in 3.14.6).
#
# Applied to the target python3 only: the issue is in the ssl module used on the device.
# Leaving python3-native unchanged avoids rebuilding every recipe that uses it.
FILESEXTRAPATHS:prepend := "${THISDIR}/python3:"

SRC_URI:append:class-target = " \
    file://CVE-2026-19445-0001.patch \
    file://CVE-2026-19445-0002.patch \
"
