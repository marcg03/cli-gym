set -o pipefail
grep ERROR missing.log | sort
echo $? > out.txt
