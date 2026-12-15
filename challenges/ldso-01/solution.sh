LD_DEBUG=libs ./app 2>&1 >/dev/null | sed -n 's/.*calling init: \(.*libver\.so\)$/\1/p' > out.txt
