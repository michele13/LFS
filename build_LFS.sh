#!/bin/sh

set -eu

export TOP=${TOP:=$PWD}
export STAGE=${STAGE:=$TOP/stage}

mkdir -v -p ${STAGE}

for script in $(ls | grep '^[0-9]*_.*.sh'); do
  i=${script%.sh}
  if [ ! -f ${STAGE}/$i ]; then
     echo "Running $script"
     ./$script
     touch ${STAGE}/$i
  fi
done 
