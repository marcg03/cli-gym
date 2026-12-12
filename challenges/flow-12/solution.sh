while read -r f; do
  case $f in
    *.jpg | *.png) echo "image: $f" ;;
    *) echo "other: $f" ;;
  esac
done < files.txt > out.txt
