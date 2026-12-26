#!/bin/sh
mount -t overlay overlay -o lowerdir=/srv/ovl/lower,upperdir=/srv/ovl/upper,workdir=/tmp/ovl-work /srv/ovl/merged
