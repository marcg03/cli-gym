find etc -name '*.conf' -exec grep -qx 'debug=true' {} \; -print > out.txt
