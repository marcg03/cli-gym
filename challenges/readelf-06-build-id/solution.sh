readelf -n app | sed -n 's/.*Build ID: //p' > out.txt
