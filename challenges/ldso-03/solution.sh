"$(patchelf --print-interpreter app)" --list ./app | awk '$2 == "=>" {print $3} $1 ~ /^\// {print $1}' | sort > out.txt
