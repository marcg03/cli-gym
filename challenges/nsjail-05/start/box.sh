#!/bin/sh
nsjail -Mo -Q -c / -E PATH -- "$@"
