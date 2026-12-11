PATH=/run/current-system/sw/bin:$PATH
while :; do
  touch /srv/data/f
  if chmod u+s /srv/data/f 2>/dev/null; then echo allowed; else echo blocked; fi > /run/app.probe
  chmod u-s /srv/data/f 2>/dev/null
  sleep 1
done
