#!/bin/sh
until [ -e /tmp/ready ]; do
sleep 5400
done
