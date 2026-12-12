sed -i '/^account .*pam_unix.so/i account required pam_succeed_if.so user notingroup contractors' /etc/pam.d/login
