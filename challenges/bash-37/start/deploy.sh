#!/usr/bin/env bash
dir=$1
cd $dir
for f in $(ls *.tar); do
    echo extracting $f
done
rm -rf $dir/cache
