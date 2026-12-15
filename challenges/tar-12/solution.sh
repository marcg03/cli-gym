tar -cf app-1.0.tar --transform 's,^proj,app-1.0,' proj
tar -tf app-1.0.tar > out.txt
