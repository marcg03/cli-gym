for f in incoming/*; do
    id=$(readelf -n "$f" | sed -n 's/.*Build ID: //p')
    mkdir -p debug/.build-id/${id:0:2}
    mv "$f" debug/.build-id/${id:0:2}/${id:2}.debug
done
