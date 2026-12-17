#!/bin/sh

set -eu

if [ -r "$HOME/lfs_config.txt" ]; then
   . $HOME/lfs_config.txt
   
else   
    echo "Could not read $HOME/lfs_config.txt!"; exit 1 
fi

if [ -z "$LFS" ]; then
   echo "LFS environment variable is not set!"
   exit 1
fi

if [ ! `mountpoint -q "$LFS"` ]; then
   echo "LFS is not mounted";
   mkdir -pv $LFS
   mount -v $LFS_ROOT $LFS
fi


echo "Checking permissions on $LFS"
chown root:root $LFS
chmod 755 $LFS

echo "Downloading sources"

mkdir -pv $LFS/sources
chmod -v a+wt $LFS/sources
cd $LFS/sources

wget -c https://github.com/michele13/LFS/releases/download/r13.1-39-sysv/lfs-r31.1-39-sysv-sources.tar

tar xf lfs-r31.1-39-sysv-sources.tar

echo "Checking sources integrity"
md5sum -c md5sums

echo "Changing tarball permissions"
chown root:root $LFS/sources/*
