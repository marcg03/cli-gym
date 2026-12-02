lsmod | awk '$1 == "cfg80211" { print $4 }' | tr ',' '\n' > out.txt
