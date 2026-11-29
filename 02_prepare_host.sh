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

mkdir -pv $LFS

chown -v root:root $LFS
chmod -v 755 $LFS

mkdir -v $LFS/sources
chmod -v a+wt $LFS/sources

cp -v BOOK/wget-list $LFS/sources/wget-list-sysv
cp -v BOOK/md5sums $LFS/sources/


echo "SUCCESS"

exit 0


