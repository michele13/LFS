#!/bin/sh

PKGNAM=binutils
VERSION=2.47

set -eu

LFS=${LFS:-/mnt/lfs}
LFS_TGT=${LFS_TGT:-"$(uname -m)-lfs-linux-gnu"}

rm -rf $PKGNAM-$VERSION
tar xf $LFS/sources/$PKGNAM-$VERSION.tar.*
cd $PKGNAM-$VERSION

mkdir -v build
cd build

../configure --prefix=$LFS/tools \
  --with-sysroot=$LFS \
  --target=$LFS_TGT \
  --disable-nls \
  --enable-gprofng=no \
  --disable-werrror \
  --enable-new-dtags \
  --enable-default-hash-style=gnu

make
make install