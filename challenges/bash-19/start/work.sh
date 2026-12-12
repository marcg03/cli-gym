#!/usr/bin/env bash
set -e
echo 'temporary data' > work.tmp
grep total report.txt > summary.txt
rm work.tmp
