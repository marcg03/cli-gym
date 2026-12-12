greet_all() { for n in "$@"; do echo "hello $n"; done; }
greet_all Ana Ben 'Cara Lee' > out.txt
