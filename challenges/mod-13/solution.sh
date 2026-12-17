b=/run/booted-system/kernel-modules/lib/modules/$(uname -r)/modules.builtin
for m in unix dummy ipv6 veth firmware_class; do
  if grep -q "/$m\.ko$" "$b"; then echo builtin; else echo loadable; fi
done > out.txt
