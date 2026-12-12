coredumpctl debug --no-pager --debugger-arguments='-batch -ex bt' ledger 2>/dev/null | grep '^#0' | tail -1 | sed 's/ in / /' | awk '{print $3}' > out.txt
