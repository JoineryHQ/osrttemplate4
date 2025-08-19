#!/bin/bash

# Full system path to the directory containing this file, with trailing slash.
# This line determines the location of the script even when called from a bash
# prompt in another directory (in which case `pwd` will point to that directory
# instead of the one containing this script).  See http://stackoverflow.com/a/246128
MYDIR="$( cd -P "$( dirname "$(readlink -f "${BASH_SOURCE[0]}")" )" && pwd )"

JROOT=`pwd`;
if [[ ! -f "$JROOT/this_is_joomla_root.txt" ]]; then
  echo "ERROR: Could not find $JROOT/this_is_joomla_root.txt"
  echo "hint: This script must be run from within the top-level docroot of a Joomla site,"
  echo "  and as a lazy verification, we just test for existence of a file named"
  echo "  this_is_joomla_root.txt in your current working directory. If you're sure"
  echo "  that your current working dir is the top-level joomla docroot, you can"
  echo "  create a file named this_is_joomla_root.txt therein, and try again."
  exit;
fi

echo "This script will deploy all template files for osrtandromeda into the current joomla site."
echo "  Source: $MYDIR"
echo "  Target: $JROOT"
read -p "Are you sure you want to do that? [Strike enter to continue or Ctrl+C to exit now]"

echo "Gaining sudo privileges to chmod all joomla files writable ..."
sudo echo " ... thank you."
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
    || "$i" == "$MYDIR/package.sh" 
  ]]; then
    continue;
  fi;

  cp -Rp $i $JROOT/templates/osrtandromeda/.
done

cd $MYDIR;
for i in `find language -type f`; do
  cp $MYDIR/$i $JROOT/$i;
done

echo "Done. Latest osrtandromeda files deployed to this site."