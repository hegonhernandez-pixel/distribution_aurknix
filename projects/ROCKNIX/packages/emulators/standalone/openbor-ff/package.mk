# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2019-present Shanti Gilbert (https://github.com/shantigilbert)
# Copyright (C) 2021-present 351ELEC (https://github.com/351ELEC)
# Copyright (C) 2023 JELOS (https://github.com/JustEnoughLinuxOS)

PKG_NAME="openbor-ff"
PKG_VERSION="5cac65237db9b1409a0b7ee4a1a64d6507834915"
PKG_SITE="https://github.com/AveyondFly/openbor-fflns"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain SDL2 SDL2_gfx libogg libvorbisidec libvpx libpng"
PKG_LONGDESC="OpenBOR is the ultimate 2D side scrolling engine for beat em' ups, shooters, and more!"
PKG_TOOLCHAIN="make"
GET_HANDLER_SUPPORT="git"

pre_configure_target() {
  PKG_MAKE_OPTS_TARGET="BUILD_LINUX_${ARCH}=1 -C ${PKG_BUILD}/engine SDKPATH=${SYSROOT_PREFIX} PREFIX=${TARGET_NAME}"
  cd ${PKG_BUILD}
  sed -i "s|-Werror||g" engine/Makefile
  # FIX 2026-11-29 (Moose): el sed anterior solo normalizaba el prefijo duplicado
  # (aarch64-...-aarch64-...-strip) y sobre un arbol virgen no cambiaba nada, con lo que
  # STRIP quedaba como "strip" del host y el enlace fallaba con:
  #   strip: Unable to recognise the format of the input file `OpenBOR.elf'
  #   make[1]: *** [Makefile:741: OpenBOR] Error 1
  # El sed original de ROCKNIX tampoco es idempotente: aplicado 2 veces sobre el mismo
  # arbol duplica el prefijo. Estos dos seds cubren los 3 casos (virgen, ya corregido,
  # duplicado) y son idempotentes (verificado en /tmp contra engine/Makefile el 29 nov).
  # OJO con los escapes: ${TARGET_NAME} va SIN backslash para que BASH lo expanda al
  # prefijo literal (aarch64-rocknix-linux-gnu); con backslash quedaria el literal
  # "${TARGET_NAME}" en el Makefile y make lo expandiria a vacio (fallo del intento 2).
  sed -i "s|aarch64-rocknix-linux-gnu-aarch64-rocknix-linux-gnu-strip|aarch64-rocknix-linux-gnu-strip|g" engine/Makefile
  sed -i "s|^STRIP[[:space:]]*=[[:space:]]*strip \$(TARGET)|STRIP = ${TARGET_NAME}-strip \$(TARGET)|g" engine/Makefile
}

pre_make_target() {
  cd ${PKG_BUILD}/engine
  chmod 775 ./version.sh
  ./version.sh
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/bin
  cp OpenBOR ${INSTALL}/usr/bin/OpenBOR-ff
  chmod 0777 ${INSTALL}/usr/bin/*
}
