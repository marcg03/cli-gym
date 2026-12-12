./gen | grep ok | sort > /dev/null
echo "${PIPESTATUS[@]}" > status.txt
