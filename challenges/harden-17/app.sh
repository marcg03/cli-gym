PATH=/run/current-system/sw/bin:$PATH
exec python3 -c '
import socket, time
s = socket.socket(); s.bind(("127.0.0.1", 80)); s.listen()
while True: time.sleep(60)'
