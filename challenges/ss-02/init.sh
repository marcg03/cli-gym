pkill -f '^python3 /tmp/hold' 2>/dev/null || true
sleep 0.2
cat > /tmp/hold <<'PY'
import os, socket, sys, time
open('/proc/self/comm', 'w').write(sys.argv[1])
keep = []
for a in sys.argv[2:]:
    kind, _, arg = a.partition('=')
    if kind == 'cwd': os.chdir(arg)
    elif kind == 'read': keep.append(open(arg))
    elif kind == 'write': keep.append(open(arg, 'a'))
    elif kind == 'listen':
        s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        s.bind(('127.0.0.1', int(arg))); s.listen(); keep.append(s); lst = s
    elif kind == 'connect':
        for i in range(50):
            try: keep.append(socket.create_connection(('127.0.0.1', int(arg)))); break
            except OSError: time.sleep(0.1)
    elif kind == 'accept': keep.append(lst.accept()[0])
    elif kind == 'udp':
        u = socket.socket(socket.AF_INET, socket.SOCK_DGRAM); u.bind(('127.0.0.1', int(arg))); keep.append(u)
    elif kind == 'unlink': os.unlink(arg)
time.sleep(10**6)
PY
h() { nohup python3 /tmp/hold "$@" > /dev/null 2>&1 < /dev/null & }
h pgsql listen=5432 accept accept accept
h app connect=5432 connect=5432 connect=5432
h pool listen=6432 accept
h other connect=6432
sleep 0.8
