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
  LFS=$PWD/build/lfs
fi

echo -n "set umask 022 and LFS location to "
export LFS
echo "$LFS"
umask 022

if [ `umask` != "0022" ]; then
  echo "Could not set umask"
  exit 2
fi
