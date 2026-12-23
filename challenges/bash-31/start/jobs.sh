#!/usr/bin/env bash
./job.sh 0.3 0 & a=$!
./job.sh 0.1 3 & b=$!
./job.sh 0.2 0 & c=$!
# save each job's exit status here
