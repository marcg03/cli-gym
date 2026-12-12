coredumpctl info --no-pager indexer | sed -n 's/^ *Signal: [0-9]* (\([A-Z]*\)).*/SIG\1/p' > out.txt
