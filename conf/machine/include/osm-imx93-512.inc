# ADLINK OSM-IMX93 with 512MB LPDDR4X
# Pulled in by local.conf when UBOOT_EXTRA_CONFIGS contains LPDDR4_512MB

KERNEL_DEVICETREE_BASENAME = "osm-imx93-512"

# kernel
EXTRA_KERNEL_DTS = " \
    file://osm-imx93/osm-imx93-512.dts \
    file://osm-imx93/osm-imx93-512-lvds-panel.dts \
"

# u-boot
UBOOT_DTB_NAME:osm-imx93 = "osm-imx93-512.dtb"

EXTRA_UBOOT_DTS = " \
    file://osm-imx93/osm-imx93-512.dts \
    file://osm-imx93/osm-imx93-512-u-boot.dtsi \
"

UBOOT_CONFIG_BASENAME = "imx93_osm_512"
UBOOT_CONFIG[fspi] = "${UBOOT_CONFIG_BASENAME}_defconfig"

EXTRA_UBOOT_PATCHES = " \
  file://osm-imx93/imx93_osm_512_defconfig \
  file://osm-imx93/0001-Added-Adlink-osm-imx93-Board-support.patch \
  file://osm-imx93/0002-OSM-IMX93-512-Change-npu-allocation.patch \
  file://osm-imx93/0003-OSM-IMX93-512-Add-512mb-timing-support.patch \
"

# no OP-TEE on 512MB
IMAGE_INSTALL:remove = "packagegroup-imx-security oem-prov-app"
MACHINE_FEATURES:remove = "optee"
