# CVE fixes for curl 8.19.0. oe-core 42fa856a (wrynose) carries no curl CVE patches.
#
# CVE-2026-7168, CVE-2026-8927, CVE-2026-9079: copied unchanged from oe-core wrynose
# meta/recipes-support/curl/curl/ (commits d6e0ac1e6bfa, 0171c937b179, 8837882db6db).
# Remove them when oe-core is updated to a revision that has them, otherwise
# do_patch fails on the duplicates.
#
# CVE-2026-86414, CVE-2026-8926, CVE-2026-11856: backports of the upstream curl fixes
# to 8.19.0, not in oe-core wrynose yet. See "Backport Changes" in each patch.
FILESEXTRAPATHS:prepend := "${THISDIR}/curl:"

SRC_URI += " \
    file://CVE-2026-7168.patch \
    file://CVE-2026-8927.patch \
    file://CVE-2026-9079.patch \
    file://CVE-2026-86414.patch \
    file://CVE-2026-8926.patch \
    file://CVE-2026-11856.patch \
"
