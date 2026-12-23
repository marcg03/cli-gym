#!/bin/sh
echo starting
(sleep 0; date > /dev/null) &
wait
ls /etc > /dev/null
