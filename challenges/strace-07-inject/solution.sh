strace -o /dev/null -e inject=write:error=ENOSPC:when=1 ./store 2> out.txt
