#!/bin/sh

set -eu

#LFS_DISK=/dev/sdb
#EFI_PARTITION=/dev/sdb1
#LFS_PARTITION=/dev/sdb2

if [ ! -r "config.txt" ]; then
   
   read -p "Which disk do you want to use to install LFS? " LFS_DISK
   read -p "Do you want to use the entire disk for LFS? (y/N) " ans
   ans="${ans:-n}"
   if [ "$ans" = "Y" ] || [ "$ans" = "y" ]; then
     LFS_EFI=${LFS_DISK}1
     LFS_ROOT=${LFS_DISK}2
   else 
     read -p "Specify EFI partition: " LFS_EFI
     read -p "Specify LFS root partition: " LFS_ROOT
   fi
   read -p "Do you want to auto partition the disk $LFS_DISK? (y/N) " auto_format
   auto_format="${auto_format:-n}"
   
cat > config.txt << EOF
auto_format="${auto_format}"
LFS_DISK=${LFS_DISK}
LFS_EFI=${LFS_EFI}
LFS_ROOT=${LFS_ROOT}
EOF

else

. ./config.txt
 
fi

export auto_format LFS_DISK LFS_EFI LFS_ROOT

echo "=== config.txt==="
cat config.txt
echo "

LFS Disk is: $LFS_DISK
LFS EFI partition is: $LFS_EFI
LFS root partition is: $LFS_ROOT
"

if [ "$auto_format" = "y" ] || [ "$auto_format" = "Y" ]; then

read -p "The data on $LFS_DISK will be destroyed! Comtinue? (y/N) " ans
ans="${ans:-n}"
if [ "$ans" = "Y" ] || [ "$ans" = "y" ]; then

fdisk $LFS_DISK << EOF
o
n
p


+500M
t
ef
n
p



w
EOF

echo "formatting EFI partition"
mkfs.vfat -F32 -n "EFI" "$LFS_EFI"
mkfs.ext4 -L "LFS_ROOT" "$LFS_ROOT"
fi
fi

