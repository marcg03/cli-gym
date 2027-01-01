busctl call org.freedesktop.systemd1 /org/freedesktop/systemd1 \
  org.freedesktop.systemd1.Manager StartTransientUnit 'ssa(sv)a(sa(sv))' \
  late.scope fail \
  2 PIDs au 1 "$(pgrep -fx 'sleep 4242')" MemoryMax t $((200 * 1024 * 1024)) \
  0
