cat > greet.sh <<'EOF'
#!/usr/bin/env bash
name=world
loud=no
while getopts 'n:l' opt; do
  case $opt in
    n) name=$OPTARG ;;
    l) loud=yes ;;
  esac
done

msg="hello $name"
[ "$loud" = yes ] && msg=${msg^^}
echo "$msg"
EOF
