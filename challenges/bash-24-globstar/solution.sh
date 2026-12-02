shopt -s globstar
f=(docs/**/*.md)
echo "${#f[@]}" > out.txt
