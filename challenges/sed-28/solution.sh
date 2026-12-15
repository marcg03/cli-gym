sed -e '/ERROR/w errors.txt' -e '/ERROR/d' app.log > out.txt
