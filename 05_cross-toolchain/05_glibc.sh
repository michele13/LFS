#!/bin/sh

PKGNAM=glibc
VERSION=2.44

set -eu

rm -rf $PKGNAM-$VERSION
tar xf $LFS/sources/$PKGNAM-$VERSION.tar.*
cd $PKGNAM-$VERSION

case $(uname -m) in
    i?86)   ln -sfv ld-linux.so.2 $LFS/lib/ld-lsb.so.3
    ;;
    x86_64) ln -sfv ../lib/ld-linux-x86-64.so.2 $LFS/lib64
            ln -sfv ../lib/ld-linux-x86-64.so.2 $LFS/lib64/ld-lsb-x86-64.so.3
    ;;
esac



# Some of the Glibc programs use the non-FHS-compliant /var/db directory to store their runtime data. Apply the following patch to make such programs store their runtime data in the FHS-compliant locations: 

patch -Np1 -i $LFS/sources/glibc-fhs-1.patch

# Fix various issues identified after the glibc 2.44 release
patch -Np1 -i $LFS/sources/glibc-2.44-upstream_fixes-4.patch

mkdir -v build
cd       build

# Ensure that the ldconfig and sln utilities are installed into /usr/sbin
echo "rootsbindir=/usr/sbin" > configparms

../configure                             \
      --prefix=/usr                      \
      --host=$LFS_TGT                    \
      --build=$(../scripts/config.guess) \
      --disable-nscd                     \
      libc_cv_slibdir=/usr/lib           \
      --enable-kernel=5.10
      
      
make


# Fix a hard coded path to the executable loader in the ldd script

sed '/RTLDLIST=/s@/usr@@g' -i elf/ldd

make DESTDIR=$LFS install