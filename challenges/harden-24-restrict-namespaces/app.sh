PATH=/run/current-system/sw/bin:$PATH
while :; do
  if unshare -n true 2>/dev/null; then echo allowed; else echo blocked; fi > /run/app.probe
  sleep 1
done
