echo 'vm.swappiness = 10' > /etc/sysctl.d/90-swappiness.conf
sysctl --system
