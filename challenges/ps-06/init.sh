pkill -f 'worker|bytearray|supervisor|os.fork' 2>/dev/null; sleep 0.2
nohup python3 -c 'import os, time
if os.fork() == 0: os._exit(0)
time.sleep(4000)' >/dev/null 2>&1 < /dev/null &
sleep 0.5
