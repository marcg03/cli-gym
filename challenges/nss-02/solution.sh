getent hosts cache.internal | awk '{ print $1 }' > out.txt
