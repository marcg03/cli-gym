grep -q GenuineIntel /proc/cpuinfo && echo kvm_intel > out.txt || echo kvm_amd > out.txt
