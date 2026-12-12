sed -i '/^account .*pam_unix.so/i account required pam_nologin.so' /etc/pam.d/login
