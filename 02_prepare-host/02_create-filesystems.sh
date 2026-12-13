#!/bin/sh

if [ -r $HOME/lfs_config.txt ]; then
   . $HOME/lfs_config.txt
else 
   echo "Cound not find $HOME/lfs_config.txt!"; exit 1
fi  

echo "formatting EFI partition"
mkfs.vfat -F32 -n "EFI" "$LFS_EFI"

echo "formatting LFS_ROOT partition"
mkfs.ext4 -L "LFS_ROOT" "$LFS_ROOT"
fi
fi

read -p "Mount LFS partition when you boot the host? (Y/n) " ans
ans=${ans:-y}
if [ "$ans" = "Y" ] || [ "$ans" = "y" ];
  echo "$LFS_ROOT $LFS ext4 defaults 1 1" >> /etc/fstab
fi  