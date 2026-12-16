#!/bin/sh

set -eu

TOP=${PWD}
STAGE=${TOP}/stage
WORKDIR=${LFS}/sources/cross

LFS=${LFS:-/mnt/lfs}

mkdir -v -p ${STAGE}
rm -rf ${WORKDIR}
install -v -d -o lfs -g lfs ${WORKDIR}
install -v ${TOP}/*.sh ${WORKDIR}

tools="binutils-pass1 gcc-pass1 linux-headers glibc libstdcxx"


for i in $tools; do
  if [ ! -f ${STAGE}/$i ]; then
     su - lfs -c ". ~/.bashrc; cd ${WORKDIR}; ./$i.sh"
     touch ${STAGE}/$i
  fi
done 