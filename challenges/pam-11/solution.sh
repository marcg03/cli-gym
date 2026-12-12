sed -i '$a session optional pam_exec.so type=open_session /usr/local/bin/su-log' /etc/pam.d/su
