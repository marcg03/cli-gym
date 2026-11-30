flock -n /tmp/job.lock ./job.sh; echo $? > out.txt
