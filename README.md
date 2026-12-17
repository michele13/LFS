# LFS 13.1-39 Sysvinit

This branch contains the book and the build scripts of LFS-31.3-39 (sysv). This is a snapshot of the [development version](https://www.linuxfromscratch.org/lfs/view/development/)

This branch will try to follow the book as precisely as possible.

The package versions are frozen. No updates will occur at this time

See the current [development status](kb/notes/DEVLOG.md) of the project

## Download this repo

You can clone the repository and check out the r13.1-39-sysv branch directly with:

```bash
git clone --branch r13.1-39-sysv --single-branch https://github.com/michele13/LFS.git
```

Or you can clone the repo with

```bash
git clone https://github.com/michele13/LFS.git
```

And then..

```bash
git fetch origin
git switch --track origin/r13.1-39-sysv
```

To update the repo simply type

```bash
git pull
```

If you have made edits to your local folder (for quick bug fixes) and you want to restore the branch to the lastest official update use:

```bash
git pull
git reset --hard origin/r13.1-39-sysv
```


## Setup a Host System

To build LFS we use a [virtual machine] created with QEMU.

[virtual machine]: kb/docs/setup.md

## Divergences from the book

### 1. Sources download

We download the sources from <https://github.com/michele13/LFS/releases/download/r13.1-39-sysv/lfs-r31.1-39-sysv-sources.tar> rather than using the `wget-list` file because the sources fail to download sometimes. 

We do this also because otherwise we would have a md5sum mismatch with the lfs-bootscripts and who knows what else.

### 2. Setting Up the environment

Rather then creating the files in place using the *lfs* user, we copy the files from the `skel` directory.
