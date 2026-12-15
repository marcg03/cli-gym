le() { echo $((16#$(xxd -s "$2" -l "$3" -e -g "$3" "$1" | awk '{print $2}'))); }
phoff=$(le core 0x20 8); phnum=$(le core 0x38 2)
for ((i = 0; i < phnum; i++)); do
    ph=$((phoff + i * 56))
    if [ "$(le core $ph 4)" = 4 ]; then note=$(le core $((ph + 8)) 8); end=$((note + $(le core $((ph + 32)) 8))); fi
done
p=$note
while [ $p -lt $end ]; do
    namesz=$(le core $p 4); descsz=$(le core $((p + 4)) 4); type=$(le core $((p + 8)) 4)
    desc=$((p + 12 + (namesz + 3) / 4 * 4))
    case $type in
        1) [ -n "${rip:-}" ] || rip=$(le core $((desc + 112 + 16 * 8)) 8) ;;
        $((0x46494c45))) filedesc=$desc; filesz=$descsz ;;
    esac
    p=$((desc + (descsz + 3) / 4 * 4))
done
count=$(le core $filedesc 8); pagesz=$(le core $((filedesc + 8)) 8)
mapfile -t fpath < <(dd if=core bs=1 skip=$((filedesc + 16 + count * 24)) count=$((filesz - 16 - count * 24)) status=none | tr '\0' '\n')
for ((i = 0; i < count; i++)); do
    e=$((filedesc + 16 + i * 24))
    fstart[i]=$(le core $e 8); fend[i]=$(le core $((e + 8)) 8); fpgoff[i]=$(( $(le core $((e + 16)) 8) * pagesz ))
done
for ((i = 0; i < count; i++)); do
    if [ $rip -ge ${fstart[i]} ] && [ $rip -lt ${fend[i]} ]; then echo "${fpath[i]}" > out.txt; fi
done
