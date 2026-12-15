truncate -s 50M vm.img
printf 'boot' | dd of=vm.img conv=notrunc status=none
