# Build scripts strategy

## Build all packages in loop


```bash
#!/bin/sh

set -eu

STAGE=${PWD}/stage

mkdir -p ${STAGE}

tools="binutils-pass1 gcc-pass1 linux-headers"

for i in $tools; do
  if [ ! -f ${STAGE}/$i ]; then
     . $i.sh
     touch ${STAGE}/$i
  fi
done  
```

### Credits

https://github.com/emmett1/lfs-scripts/blob/master/bootstrap.sh

If I want to use make I need to sort the scripts before I run them

https://stackoverflow.com/questions/40625024/sorting-object-files-in-gcc-makefile-in-descending-order

## Build script example

```bash
#!/bin/sh

PKGNAM=
VERSION=

set -eu

rm -rf $PKGNAM-$VERSION
tar xf $LFS/sources/$PKGNAM-$VERSION.tar.*
cd $PKGNAM-$VERSION

./configure --prefix=/usr

make
make install

```