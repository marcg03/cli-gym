for m in mirror*; do gpg --batch --verify $m/deploy.sh.asc $m/deploy.sh 2>/dev/null || echo $m; done > bad.txt
