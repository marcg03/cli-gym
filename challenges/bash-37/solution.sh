shellcheck -f gcc deploy.sh | grep -o 'SC[0-9]*' | sort -u > out.txt
