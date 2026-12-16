#!/bin/sh

set -eu

CWD=${PWD}
STAGE=${PWD}/stage

mkdir -v -m 1777 -p ${STAGE} build
cd build

tools="binutils-pass1 gcc-pass1 linux-headers glibc libstdcxx"


for i in $tools; do
  if [ ! -f ${STAGE}/$i ]; then
     su - lfs -c "../$i.sh"
     touch ${STAGE}/$i
  fi
done 