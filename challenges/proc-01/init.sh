# Several hogs, started in between programs whose names contain hog, so a
# partial match lists too much and picking them out by eye is slow.
pkill -f '/tmp/(hog|hogwatch|warthog)( |$)' 2>/dev/null || true
pkill -x sleep 2>/dev/null || true
sleep 0.2
for name in hog hogwatch warthog; do
  printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/$name
  chmod +x /tmp/$name
done
for i in 1 2 3 4 5 6 7 8; do
  # every other round starts them with an argument
  arg=; if [ $((i % 2)) = 0 ]; then arg=--pen=$i; fi
  for name in hogwatch hog warthog; do
    nohup /tmp/$name $arg >/dev/null 2>&1 < /dev/null &
  done
done
sleep 0.5
