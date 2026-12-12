path=/var/log/nginx/access.log
echo "${path##*/}" > out.txt
