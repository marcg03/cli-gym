#!/usr/bin/env bash
# Sends every queued job (appends it to sent.txt), empties the queue and
# prints how many jobs it sent.
cat queue.txt >> sent.txt
wc -l < queue.txt
: > queue.txt
