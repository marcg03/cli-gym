printf gym | cryptsetup luksFormat --batch-mode /dev/vda
printf gym | cryptsetup open /dev/vda vault
