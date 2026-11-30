#!/bin/bash

set -e

if [ $UID = "0" ]; then
  echo "You must run this as your current user!"
  exit 2
fi

mkdir -pv $PWD/build/.local
ln -svf $PWD/build/.local .local

cat > $PWD/build/.local/shell.sh << "EOF"
#!/bin/bash

# Clear environment variables by restarting script w/bare minimum passed through
# https://github.com/landley/toybox/blob/master/mkroot/mkroot.sh

[ -z "$NOCLEAR" ] && \
  exec env -i NOCLEAR=1 HOME=$HOME TERM=$TERM "$0" "$@"

unset NOCLEAR

[ -r .local/env ] && . .local/env


bash --noprofile --norc "$@"
EOF

chmod +x $PWD/build/.local/shell.sh

cat > $PWD/build/.local/env << "EOF"
PS1='\u:\w\$ '
set +h
umask 022
LFS=$PWD/lfs
LC_ALL=POSIX
LFS_TGT=$(uname -m)-lfs-linux-gnu
PATH=/usr/bin
if [ ! -L /bin ]; then PATH=/bin:$PATH; fi
PATH=$LFS/tools/bin:$PATH
CONFIG_SITE=$LFS/usr/share/config.site
export PS1 LFS LC_ALL LFS_TGT PATH CONFIG_SITE
EOF
