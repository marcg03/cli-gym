version=v12.4.1
[[ $version =~ ^v([0-9]+)\. ]] && echo "${BASH_REMATCH[1]}" > out.txt
