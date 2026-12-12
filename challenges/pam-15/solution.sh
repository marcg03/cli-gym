sed -i '/pam_wheel.so/d; /pam_rootok.so/a auth      requisite   pam_wheel.so use_uid' /etc/pam.d/su
