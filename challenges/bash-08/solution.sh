mapfile -t hosts < hosts.txt
echo "${hosts[2]}" > out.txt
