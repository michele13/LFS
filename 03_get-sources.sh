#!/bin/bash

set -e

if [ $UID != "0" ]; then
  echo "You must run this as root"
  exit 2
fi

if [ -r config.txt ]; then
  . config.txt
fi  

if [ -z "$LFS" ]; then
  LFS=$PWD/.local/lfs
fi

echo -n "set umask 022 and LFS location to "
export LFS
echo "$LFS"
umask 022

if [ `umask` != "0022" ]; then
  echo "Could not set umask"
  exit 2
fi

wget --continue --directory-prefix=$LFS/sources https://github.com/michele13/LFS/releases/download/r13.1-39-sysv/lfs-r31.1-39-sysv-sources.tar


pushd $LFS/sources
  tar xf lfs-r31.1-39-sysv-sources.tar
  md5sum -c md5sums
popd

chown -v root:root $LFS/sources/*

echo "SUCCESS!"

exit 0