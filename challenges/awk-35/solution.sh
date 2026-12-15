awk '/END CERT/ {f = 0} f; /BEGIN CERT/ {f = 1}' bundle.txt > out.txt
