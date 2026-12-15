LD_SHOW_AUXV=1 ./probe | awk '$1 == "AT_PHNUM:" {print $2}' > out.txt
