#!/bin/bash
set -e
. setdevkitpath.sh

# setdevkitpath.sh:76 wipes LDFLAGS, so re-assert the 16 KB page size here;
# libtool picks it up for the libfreetype.so link.
export LDFLAGS="-Wl,-z,max-page-size=16384"

cd freetype-$BUILD_FREETYPE_VERSION

echo "Building Freetype"

if [[ "$BUILD_IOS" != "1" ]]; then
  export PATH=$TOOLCHAIN/bin:$PATH
  ./configure \
    --host=$TARGET \
    --prefix=${PWD}/build_android-${TARGET_SHORT} \
    --without-zlib \
    --with-png=no \
    --with-harfbuzz=no $EXTRA_ARGS \
    || error_code=$?

if [[ "$error_code" -ne 0 ]]; then
  echo "\n\nCONFIGURE ERROR $error_code , config.log:"
  cat ${PWD}/builds/unix/config.log
  exit $error_code
fi

CFLAGS=-fno-rtti CXXFLAGS=-fno-rtti make -j4
make install

fi
