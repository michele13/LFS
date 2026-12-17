#!/bin/sh

set -eu

echo "Injecting LFS variable and umask 022 into user startup files"
if [ -r $HOME/lfs_config.txt ]; then
   . $HOME/lfs_config.txt
   echo "export LFS=$LFS; umask 022" | tee -a $HOME/.bashrc $HOME/.bash_profile $HOME/.profilels
fi

if [ -z "$LFS" ]; then
   echo "LFS is not set!"
   exit 1
fi 

echo -e "4.2. Creating a Limited Directory Layout in the LFS Filesystem  \n\n"

mkdir -pv $LFS/{etc,var} $LFS/usr/{bin,lib,sbin}

for i in bin lib sbin; do
  ln -sv usr/$i $LFS/$i
done

case $(uname -m) in
  x86_64) mkdir -pv $LFS/lib64 ;;
esac

mkdir -pv $LFS/tools

echo -e "4.3. Adding the LFS User \n\n"
groupadd lfs || true
useradd -s /bin/bash -g lfs -m -k /dev/null lfs || true

echo "Grant lfs full access to all the directories under $LFS"

chown -v lfs $LFS/{usr{,/*},var,etc,tools}
case $(uname -m) in
  x86_64) chown -v lfs $LFS/lib64 ;;
esac


echo -e "4.4. Setting Up the Environment \n\n"

[ ! -e /etc/bash.bashrc ] || mv -v /etc/bash.bashrc /etc/bash.bashrc.NOUSE

install -v -g lfs -o lfs -m 644 skel/bash_profile /home/lfs/.bash_profile
install -v -g lfs -o lfs -m 644 skel/bashrc /home/lfs/.bashrc
