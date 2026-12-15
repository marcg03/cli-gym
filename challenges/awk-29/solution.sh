awk -v RS= -F '\n' '{print $1, $2}' contacts.txt > out.txt
