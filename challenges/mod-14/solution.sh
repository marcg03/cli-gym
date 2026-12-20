cat > loaded.sh <<'SH'
#!/usr/bin/env bash
while read -r m; do
  if [ -e "/sys/module/$m/initstate" ] ||
     [ "$(modinfo -F filename "$m" 2>/dev/null)" = "(builtin)" ]; then
    echo "$m"
  fi
done < mods.txt
SH
chmod +x loaded.sh
