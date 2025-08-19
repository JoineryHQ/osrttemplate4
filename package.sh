#!/bin/bash

# Full system path to the directory containing this file, with trailing slash.
# This line determines the location of the script even when called from a bash
# prompt in another directory (in which case `pwd` will point to that directory
# instead of the one containing this script).  See http://stackoverflow.com/a/246128
MYDIR="$( cd -P "$( dirname "$(readlink -f "${BASH_SOURCE[0]}")" )" && pwd )"

JROOT=`pwd`;
if [[ ! -f "$JROOT/this_is_joomla_root.txt" ]]; then
  echo "ERROR: Could not find $JROOT/this_is_joomla_root.txt"
  echo "Hint: This script must be run from within the top-level docroot of a Joomla site,"
  echo "  and as a lazy verification, we just test for existence of a file named"
  echo "  this_is_joomla_root.txt in your current working directory. If you're sure"
  echo "  that your current working dir is the top-level joomla docroot, you can"
  echo "  create a file named this_is_joomla_root.txt therein, and try again."
  exit 1;
fi

if [[ -n $(git -C $MYDIR status --porcelain) ]]; then
  echo "ERROR: master repo $MYDIR has uncommitted changes and/or untracked files."
  echo "Hint: We want to be careful about overwriting uncommited changes, so"
  echo "  we're quiting here. You can try again after you add, commit, or ignore"
  echo "  all files in the repo."
  exit 1;
fi

echo "This script will copy all template files for osrtandromeda from the current joomla site into the master repo."
echo "  Source: $JROOT"
echo "  Target: $MYDIR"
read -p "Are you sure you want to do that? [Strike enter to continue or Ctrl+C to exit now]"

rm -rf $MYDIR/media
mkdir $MYDIR/media
cp -R $JROOT/media/templates/site/osrtandromeda/* $MYDIR/media/.

for i in $MYDIR/*; do
  if [[
    "$i" == "$MYDIR/language"
    || "$i" == "$MYDIR/media"
    || "$i" == "$MYDIR/deploy.sh"
    || "$i" == "$MYDIR/package.sh"
    || "$i" == "$MYDIR/.git"
  ]]; then
    continue;
  fi;
  rm -rf $i;
  cp -R $JROOT/templates/osrtandromeda/* $MYDIR
done


rm -rf $MYDIR/language;
for i in `find language -type f -name "*osrtandromeda*"`; do
  LANGDIRNAME=$(dirname $i);
  mkdir -p $MYDIR/$LANGDIRNAME;
  cp $JROOT/$i $MYDIR/$i;
done

echo "Done. Joomla osrtandromeda template files packaged to $MYDIR"