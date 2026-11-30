mkdir -p ~/.ssh/cm
printf '    ControlMaster auto\n    ControlPath ~/.ssh/cm/%%r@%%h:%%p\n    ControlPersist 10m\n' >> ~/.ssh/config
ssh ops@localhost true
