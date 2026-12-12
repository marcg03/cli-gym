tmux kill-server 2>/dev/null || true
rm -f /tmp/migrated
printf '#!/bin/sh\nsleep 2\necho ok > /tmp/migrated\n' > /tmp/migrate.sh && chmod +x /tmp/migrate.sh
tmux new -d -s job
