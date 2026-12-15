for f in downloads/*.tar; do
  if openssl dgst -sha256 -verify vendor.pub -signature release.sig "$f" > /dev/null 2>&1; then basename "$f"; fi
done > out.txt
