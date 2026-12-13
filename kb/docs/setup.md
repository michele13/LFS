# Setup a Virtual Machine on QEMU to build LFS

This tutorial will setup a virtual machine to build LFS on a virtual machine.

## 1. Create the virtual hard drives

Create two virtual hard disks. One for the host:

```bash
qemu-img create -f qcow2 host.qcow2 8G
```

and one for the LFS:

```bash
qemu-img create -f qcow2 LFS.qcow2 32G
```

## 2. Get a linux ISO to boot from

We need a ISO to boot from and from which install the host system. I choose Alpine because it's small, fast to setup and it autodetcts the serial console.

> [!TIP]
> Using the Serial Console will ensure that we can use our terminal to operate the vm, we can also  use copy and paste if we need it

```bash
wget -O alpine.iso https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/x86_64/alpine-standard-3.24.4-x86_64.iso
```

## 3. Create the script

Create a script to run the virtual machine

```bash
cat > livecd.sh << "EOF"
#!/bin/sh
qemu-system-x86_64 -enable-kvm                  \
     -smp 4                       \
     -cpu host                    \
     -m 4G                        \
     -drive file=host.qcow2  \
     -drive file=LFS.qcow2  \
     -cdrom alpine.iso          \
     -drive if=pflash,format=raw,readonly=on,file=/usr/share/qemu/edk2-x86_64-code.fd \
     -boot order=d,menu=on \
     -net nic,netdev=net0         \
     -netdev user,id=net0         \
     -device ac97                 \
     -vga std                     \
     -serial mon:stdio            \
     -name "Host"
EOF

cat > run.sh << "EOF"
#!/bin/sh
qemu-system-x86_64 -enable-kvm                  \
     -smp 4                       \
     -cpu host                    \
     -m 4G                        \
     -drive file=host.qcow2  \
     -drive file=LFS.qcow2  \
     -drive if=pflash,format=raw,readonly=on,file=/usr/share/qemu/edk2-x86_64-code.fd \
     -boot order=c,menu=on \
     -net nic,netdev=net0         \
     -netdev user,id=net0         \
     -device ac97                 \
     -vga std                     \
     -serial mon:stdio            \
     -name "Host"
EOF

cat > lfs.sh << "EOF"
#!/bin/sh
qemu-system-x86_64 -enable-kvm                  \
     -smp 4                       \
     -cpu host                    \
     -m 4G                        \
     -drive file=LFS.qcow2  \
     -drive if=pflash,format=raw,readonly=on,file=/usr/share/qemu/edk2-x86_64-code.fd \
     -boot order=c,menu=on \
     -net nic,netdev=net0         \
     -netdev user,id=net0         \
     -device ac97                 \
     -vga std                     \
     -serial mon:stdio            \
     -name "Host"
EOF

chmod +x run.sh
chmod +x livecd.sh
chmod +x lfs.sh
```

## 4. Install Alpine

Run the `livecd.sh` script and install alpine in sys mode on the smaller hardrive, Then poweroff the machine

Run the `run.sh` script and login as root.

Upgrade the system

```bash
setup-apkrepos -c
apk update
apk upgrade
```
### Install the requirements

```bash
apk add shadow git bash grep coreutils alpine-sdk bison gawk findutils diffutils m4 perl gawk texinfo sed xz python3 util-linux

ln -svf /bin/bash /bin/sh

```

## 5. Download this repo

Clone this repo

```bash
git clone https://github.com/michele13/LFS.git
```

Move into the LFS directory and checkout the version that you want (e.g `r13.1-39-sysv`):

```bash
cd LFS
git checkout -b r13.1-39-sysv origin/r13.1-39-sysv
```

to update the repo issue:

```bash
git pull
```
