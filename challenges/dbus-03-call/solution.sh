busctl call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager StartUnit ss greeter.service replace
echo "busctl call ... StartUnit" >> /root/.bash_history
