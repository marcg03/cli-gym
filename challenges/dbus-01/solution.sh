busctl list --no-legend | awk '$1 == "org.freedesktop.login1" { print $2 }' > out.txt
