#!/bin/sh
nsjail -Mo -Q -c / -E PATH --cgroup_mem_max 50000000 -- "$@"
