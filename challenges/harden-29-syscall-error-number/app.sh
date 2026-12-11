PATH=/run/current-system/sw/bin:$PATH
while :; do
  hostname app-host 2>/dev/null; rc=$?
  [ $rc -gt 128 ] && exit $rc
  sleep 1
done
