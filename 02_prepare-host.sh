#!/bin/sh

name=$(basename $0)
dir=${name%.sh}

if [ -d "$dir" ]; then
  cd $dir
  ./run.sh
  cd ..
fi
