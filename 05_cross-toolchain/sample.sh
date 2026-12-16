#!/bin/sh

PKGNAM=
VERSION=

set -eu




rm -rf $PKGNAM-$VERSION
tar xf $LFS/sources/$PKGNAM-$VERSION.tar.*
cd $PKGNAM-$VERSION

./configure --prefix=/usr

make
make install
