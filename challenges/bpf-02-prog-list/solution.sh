bpftool prog show | awk -F: '/tracepoint/ && /sched_process_e/ { print $1 }' | head -1 > out.txt
