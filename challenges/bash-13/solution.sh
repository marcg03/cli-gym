while read -r v; do [[ $v =~ ^v([0-9]+)\. ]] && echo "${BASH_REMATCH[1]}"; done < versions.txt > out.txt
