#!/bin/sh

set -eu

#LFS_DISK=/dev/sdb
#EFI_PARTITION=/dev/sdb1
#LFS_PARTITION=/dev/sdb2

if [ ! -r "config.txt" ]; then
   
   read -p "Which disk do you want to use to install LFS? " LFS_DISK
   read -p "Do you want to use the entire disk for LFS? (default: y/Y) " ans
   if [ "$ans" == [Nn] ]; then
     read -p "Specify EFI partition: " LFS_EFI
     read -p "Specify LFS root partition: " LFS_ROOT
   else
     LFS_EFI=${LFS_DISK}1
     LFS_ROOT=${LFS_DISK}2
   fi
cat > config.txt << EOF
LFS_DISK=${LFS_DISK}
LFS_EFI=${LFS_EFI}
LFS_ROOT=${LFS_ROOT}
EOF
   

fi

. config.txt

export LFS_DISK LFS_EFI LFS_ROOT

cat config.txt
