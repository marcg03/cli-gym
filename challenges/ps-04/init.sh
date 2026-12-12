pkill -f 'worker|bytearray|supervisor|os.fork' 2>/dev/null; sleep 0.2
nohup python3 -c 'import time; x = bytearray(60 * 2**20); time.sleep(4000)' >/dev/null 2>&1 < /dev/null &
sleep 1
