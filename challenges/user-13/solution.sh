sed -i '/^carol:/d' /etc/passwd /etc/shadow /etc/group /etc/subuid /etc/subgid
[ -e /etc/gshadow ] && sed -i '/^carol:/d' /etc/gshadow
rm -rf /home/carol /var/spool/mail/carol /var/mail/carol
