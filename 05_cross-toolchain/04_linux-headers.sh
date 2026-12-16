#!/bin/sh

PKGNAM=linux
VERSION=7.3.1

set -eu

rm -rf $PKGNAM-$VERSION
tar xf $LFS/sources/$PKGNAM-$VERSION.tar.*
cd $PKGNAM-$VERSION

make mrproper
make headers
find usr/include -type f ! -name '*.h' -delete
cp -rv usr/include $LFS/usr
