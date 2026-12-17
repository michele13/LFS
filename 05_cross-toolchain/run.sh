#!/bin/sh

set -eu

TOP=${TOP:=$PWD}
STAGE=${STAGE:=$TOP/stage}
WORKDIR=${LFS}/sources/cross

LFS=${LFS:-/mnt/lfs}

mkdir -v -p ${STAGE}
rm -rf ${WORKDIR}
install -v -d -o lfs -g lfs ${WORKDIR}
install -v ${TOP}/*.sh ${WORKDIR}


for script in $(ls | grep '^[0-9]*_.*.sh'); do
  i=${script%.sh}
  if [ ! -f ${STAGE}/$i ]; then
     su - lfs -c ". ~/.bashrc; cd ${WORKDIR}; ./$script"
     touch ${STAGE}/$i
  fi
done 