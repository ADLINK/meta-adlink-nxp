FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:lec-imx95 = " file://0001-LEC-IMX95-Added-DDR-timing-support.patch "
SRC_URI:append:osm-imx95 = " file://0001-OSM-IMX95-Added-DDR4-timing-support.patch "
