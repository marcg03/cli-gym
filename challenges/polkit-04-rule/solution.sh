cat > /etc/polkit-1/rules.d/50-greeter.rules <<'EOF'
polkit.addRule(function(action, subject) {
  if (action.id == "org.freedesktop.systemd1.manage-units" &&
      action.lookup("unit") == "greeter.service" &&
      subject.user == "alice") {
    return polkit.Result.YES;
  }
});
EOF
sleep 2
