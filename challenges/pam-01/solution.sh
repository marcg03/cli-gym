awk '$1 == "auth" { for (i = 3; i <= NF; i++) if ($i ~ /\.so$/) { n = split($i, p, "/"); print p[n]; break } }' /etc/pam.d/su > out.txt
