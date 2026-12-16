#!/bin/sh

PKGNAM=gcc
VERSION=16.2.0

set -eu


LFS=${LFS:-/mnt/lfs}
LFS_TGT=${LFS_TGT:-"$(uname -m)-lfs-linux-gnu"}

rm -vrf $PKGNAM-$VERSION
tar vxf $LFS/sources/$PKGNAM-$VERSION.tar.*
cd $PKGNAM-$VERSION

for dep in mpfr gmp mpc; do
  tar -xvf $LFS/sources/$dep-*.tar.xz
  mv -v $dep-* $dep
done  


case $(uname -m) in
  x86_64)
    sed -e '/m64=/s/lib64/lib/' \
        -i.orig gcc/config/i386/t-linux64
 ;;
esac


mkdir -v build
cd build

../configure                  \
    --target=$LFS_TGT         \
    --prefix=$LFS/tools       \
    --with-glibc-version=2.44 \
    --with-sysroot=$LFS       \
    --with-newlib             \
    --without-headers         \
    --enable-default-pie      \
    --enable-default-ssp      \
    --disable-fixincludes     \
    --disable-nls             \
    --disable-shared          \
    --disable-multilib        \
    --disable-threads         \
    --disable-libatomic       \
    --disable-libgomp         \
    --disable-libquadmath     \
    --disable-libssp          \
    --disable-libvtv          \
    --disable-libstdcxx       \
    --enable-languages=c,c++

make
make install


cat ../gcc/{limitx,glimits,limity}.h  > \
  $($LFS_TGT-gcc -print-file-name=include)/limits.h