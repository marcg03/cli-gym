sed -i '/alias sudo=/d' .bashrc
sed -i '/\.cache\/\.b/d' .profile
rm -r .cache/.b
