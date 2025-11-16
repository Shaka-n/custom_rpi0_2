################################################################################
#
# supercollider for raspberry pi zero 2 W
################################################################################

SUPERCOLLIDER_VERSION = local
SUPERCOLLIDER_SITE = $(HOME)/dev/SuperCollider/SuperCollider
SUPERCOLLIDER_SITE_METHOD = local
SUPERCOLLIDER_SITE_LICENSE = GPL-3.0+
SUPERCOLLIDER_LICENSE_FILES = COPYING
SUPERCOLLIDER_INSTALL_STAGING = YES
SUPERCOLLIDER_INSTALL_TARGET = YES

SUPERCOLLIDER_DEPENDENCIES = \
	host-cmake \
	boost \
	fftw-single \
	libsandfile \
	alsa-lib \
	liblo \
	libuv \
	readline \
	yaml-cpp

SUPERCOLLIDER_CONF_OPTS = \
	-DCMAKE_BUILD_TYPE=Release \
	-DSC_IDE=OFF \
	-DSC_QT=OFF \
	-DNO_X11=ON \
	-DNATIVE=OFF \
	-DSC_AUDIO_API=alsa \
	-DINSTALL_HELP=OFF \
	-DENABLE_TESTSUITE=OFF \
	-DSC_ABLETON_LINK=OFF \
	-DSUPERNOVA=OFF \
	-DLIBSCSYNTH=ON \
	-DSYSTEM_BOOST=ON \
	-DSYSTEM_YAMLCPP=ON \
	-DCMAKE_INSTALL_PREFIX=/usr

$(eval $(cmake-package))
