#!/bin/sh

PKGNAM=gcc
VERSION=16.2.0

set -eu

rm -rf $PKGNAM-$VERSION
tar xf $LFS/sources/$PKGNAM-$VERSION.tar.*
cd $PKGNAM-$VERSION

mkdir build
cd build

../libstdc++-v3/configure      \
    --host=$LFS_TGT            \
    --build=$(../config.guess) \
    CXX=$LFS_TGT-gcc           \
    --prefix=/usr              \
    --disable-multilib         \
    --disable-nls              \
    --disable-libstdcxx-pch    \
    --with-gxx-include-dir=/tools/$LFS_TGT/include/c++/16.2.0

make
make DESTDIR=$LFS install

rm -v $LFS/usr/lib/lib{stdc++{,exp,fs},supc++}.la
