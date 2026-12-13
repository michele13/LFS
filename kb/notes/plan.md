# Plan of work



## 00_install-host-requirements.sh

```bash

debian(){
   apt install build-essentials gawk texinfo bison
}

```

## 01_partition-disk.sh** 

This script will partition the target disk with parted.

the target disk is selected with the `LFS_DISK` variable, contained inside config.txt. Example:

```
LFS_DISK=/dev/sdb
EFI_PARTITION=/dev/sdb1
LFS_PARTITION=/dev/sdb2
```
EFI partition is 500MB. LFS partition is the rest of the disk