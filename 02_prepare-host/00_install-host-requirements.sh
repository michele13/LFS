#!/bin/sh

set -eu

debian(){
   apt update
   apt dist-upgrade -y
   apt install -y build-essential gawk texinfo bison
   ln -svf /bin/bash /bin/sh
}

alpine(){
   setup-apkrepos -c
   apk update
   apk upgrade
   apk add bash grep util-linux coreutils alpine-sdk bison gawk findutils diffutils m4 perl gawk texinfo sed xz python3 shadow
   ln -svf /bin/bash /bin/sh
}

[ -r /etc/os-release ] && . /etc/os-release

case $ID in 
  debian|ubuntu) debian ;;
  alpine) alpine
   ;;
  *) echo "Unknown distro"; exit 1 ;;
esac

