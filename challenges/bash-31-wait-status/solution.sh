echo 'for p in $a $b $c; do wait "$p"; echo $?; done > out.txt' >> jobs.sh
bash jobs.sh
