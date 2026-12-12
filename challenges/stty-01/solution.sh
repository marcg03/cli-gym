stty -a | grep -o 'werase = [^;]*' | cut -d' ' -f3 > out.txt
