for h in git.gym db.gym web.gym; do ssh-keygen -q -t ed25519 -N '' -f /tmp/hk_$h; echo "$h $(cut -d' ' -f1,2 /tmp/hk_$h.pub)"; done > known_hosts
ssh-keygen -q -t ed25519 -N '' -f /tmp/hk_new; echo "db.gym $(cut -d' ' -f1,2 /tmp/hk_new.pub)" > /tmp/.db_new
