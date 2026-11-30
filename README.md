# LFS 13.1-39 Sysvinit

This branch contains the book and the build scripts of LFS-31.3-39 (sysv). This is a snapshot of the [development version](https://www.linuxfromscratch.org/lfs/view/development/)

This branch will try to follow the book as precisely as possible.

The version of the packages is frozen. No updates will occur at this time

## Divergences from the book

### 1. Customise the LFS variable

you can customise the LFS variable by using this command:

```bash
	echo LFS=/mnt/lfs > config.txt
```
	
otherwise the default value will be used: `$PWD/build/lfs`

### 2. Sources download

We download the sources from <https://github.com/michele13/LFS/releases/download/r13.1-39-sysv/lfs-r31.1-39-sysv-sources.tar> rather than using the `wget-list` file because the sources fail to download sometimes. 

We do this also because otherwise we would have a md5sum mismatch with the lfs-bootscripts and who knows what else.

### 3. Chapter 4 - No *lfs* user

Instead of creating the *lfs* user we create and empty directory at the beginning of the build and we put the startup files there.