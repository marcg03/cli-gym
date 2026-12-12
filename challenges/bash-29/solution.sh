sed -i 's/^    local data=\$(cat \/nonexistent\/config 2>\/dev\/null)$/    local data\n    data=$(cat \/nonexistent\/config 2>\/dev\/null)/' fetch.sh
