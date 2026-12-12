sed -i 's|pam_limits.so$|pam_limits.so conf=/etc/security/limits.conf|' /etc/pam.d/su
