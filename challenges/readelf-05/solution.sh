readelf -d app | sed -n 's/.*Library runpath: \[\(.*\)\]/\1/p' > out.txt
