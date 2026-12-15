curl -s -c cookies.txt -d 'user=ana&pass=s3cret' http://127.0.0.1:8080/login > /dev/null
curl -s -b cookies.txt http://127.0.0.1:8080/account > out.txt
