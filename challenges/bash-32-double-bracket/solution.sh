sed -i 's/^if \[ \$f = \*\.txt \]; then$/if [[ $f == *.txt ]]; then/' kind.sh
