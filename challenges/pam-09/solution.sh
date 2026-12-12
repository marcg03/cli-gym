sed -i '/pam_rootok.so/a auth required pam_wheel.so use_uid' /etc/pam.d/su
