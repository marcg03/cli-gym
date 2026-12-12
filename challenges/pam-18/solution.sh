sed -i '/pam_wheel.so/d; /pam_rootok.so/a auth required pam_wheel.so use_uid' /etc/pam.d/su
