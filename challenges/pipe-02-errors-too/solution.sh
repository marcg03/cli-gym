cat a.txt missing.txt nope.txt b.txt 2>&1 | grep 'No such' > out.txt
