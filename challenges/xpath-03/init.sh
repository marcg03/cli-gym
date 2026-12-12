mkdir -p shared conf
echo 'port=80' > shared/web.conf
echo 'host=db' > conf/db.conf
ln -s ../shared/web.conf conf/web.conf
