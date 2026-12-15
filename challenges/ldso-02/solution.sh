LD_DEBUG=bindings ./app 2>&1 >/dev/null | grep "symbol \`greet'" | sed 's/.* to \([^ ]*\) .*/\1/' | xargs basename > out.txt
