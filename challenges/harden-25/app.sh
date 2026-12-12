PATH=/run/current-system/sw/bin:$PATH
while :; do
  (exec 3<>/dev/tcp/127.0.0.1/9) 2>&1 | tail -1 > /run/app.probe
  sleep 1
done
