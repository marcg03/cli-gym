#!/bin/sh
bwrap --ro-bind / / "$@"
