#!/bin/sh

set -eu

TOP=$PWD
STAGE=$TOP/stage

mkdir -v -p ${STAGE}

for script in $(ls | grep '^[0-9]*_.*.sh'); do
  i=${script%.sh}
  if [ ! -f ${STAGE}/$i ]; then
     echo "Running $script"
     ./$script
     touch ${STAGE}/$i
  fi
done 
