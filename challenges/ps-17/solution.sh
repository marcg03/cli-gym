ps --forest -s "$(ps -C supervisor -o sid= | tr -d ' ')" -o pid=,comm= > out.txt
