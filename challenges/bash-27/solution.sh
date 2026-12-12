sed -i 's|^grep -c . logs/\*.log \| while IFS=: read -r f n; do$|while IFS=: read -r f n; do|; s|^done$|done < <(grep -c . logs/*.log)|' count.sh
