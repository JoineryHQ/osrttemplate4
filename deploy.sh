#!/bin/bash

# Full system path to the directory containing this file, with trailing slash.
# This line determines the location of the script even when called from a bash
# prompt in another directory (in which case `pwd` will point to that directory
# instead of the one containing this script).  See http://stackoverflow.com/a/246128
MYDIR="$( cd -P "$( dirname "$(readlink -f "${BASH_SOURCE[0]}")" )" && pwd )"

JROOT="/var/www/j4"
sudo chmod -R a+rw $JROOT;

rm -rf $JROOT/media/templates/site/osrtandromeda/
mkdir -p $JROOT/media/templates/site/osrtandromeda
cp -Rp $MYDIR/media/* $JROOT/media/templates/site/osrtandromeda/.

rm -rf $JROOT/templates/osrtandromeda
mkdir -p $JROOT/templates/osrtandromeda
for i in $MYDIR/*; do
  if [[ 
    "$i" == "$MYDIR/language" 
    || "$i" == "$MYDIR/media" 
    || "$i" == "$MYDIR/deploy.sh" 
  ]]; then
    continue;
  fi;

  cp -Rp $i $JROOT/templates/osrtandromeda/.
done

cd $MYDIR;
for i in `find language -type f`; do
  cp $MYDIR/$i $JROOT/$i;
done
