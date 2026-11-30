printf 'restrict,from="10.0.0.0/8",command="/usr/local/bin/backup" %s\n' "$(cat id_ci.pub)" >> authorized_keys
