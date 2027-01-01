#!/bin/sh
# Stands in for a real compressor. note-run saves how it was started, for gym check.
note-run pack
gzip | wc -c
