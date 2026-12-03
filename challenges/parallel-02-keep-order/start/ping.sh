#!/bin/sh
case $1 in web1) s=0.8;; db1) s=0.1;; cache1) s=0.5;; web2) s=0.05;; *) s=0.3;; esac
sleep $s
echo "$1 up"
