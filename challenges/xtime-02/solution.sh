find logs -type f -newermt "$(cat cutoff.txt)" -printf '%f\n' > out.txt
