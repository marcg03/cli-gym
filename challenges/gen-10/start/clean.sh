#!/bin/sh
nix profile wipe-history --profile ./system --older-than 2w
