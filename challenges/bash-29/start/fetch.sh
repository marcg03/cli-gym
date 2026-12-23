#!/usr/bin/env bash
fetch() {
    local data=$(cat /nonexistent/config 2>/dev/null)
    if [ $? -ne 0 ]; then
        echo "fetch failed"
        return 1
    fi
    echo "got $data"
}
fetch
