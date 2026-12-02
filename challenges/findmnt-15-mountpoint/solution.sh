for d in /persist /srv /srv/www /scratch; do mountpoint -q $d && echo $d; done > out.txt
true
