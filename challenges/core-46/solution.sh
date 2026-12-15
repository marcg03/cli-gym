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
    case ${fpath[i]} in */walk) [ ${fpgoff[i]} = 0 ] && { base=${fstart[i]}; break; } ;; esac
done
for ((i = 0; i < phnum; i++)); do
    ph=$((phoff + i * 56))
    [ "$(le core $ph 4)" = 1 ] && [ "$(le core $((ph + 16)) 8)" = $base ] && img=$(le core $((ph + 8)) 8)
done
ephoff=$(le core $((img + 0x20)) 8); ephnum=$(le core $((img + 0x38)) 2)
for ((i = 0; i < ephnum; i++)); do
    ph=$((img + ephoff + i * 56))
    [ "$(le core $ph 4)" = 4 ] || continue
    p=$((img + $(le core $((ph + 8)) 8))); stop=$((p + $(le core $((ph + 32)) 8)))
    while [ $p -lt $stop ]; do
        namesz=$(le core $p 4); descsz=$(le core $((p + 4)) 4); type=$(le core $((p + 8)) 4)
        desc=$((p + 12 + (namesz + 3) / 4 * 4))
        [ $type = 3 ] && id=$(xxd -s $desc -l $descsz -p core | tr -d '\n')
        p=$((desc + (descsz + 3) / 4 * 4))
    done
done
off=$((rip - base)); dbg="debug/.build-id/${id:0:2}/${id:2}.debug"
shoff=$(le $dbg 0x28 8); shnum=$(le $dbg 0x3c 2)
for ((i = 0; i < shnum; i++)); do
    sh=$((shoff + i * 64))
    if [ "$(le $dbg $((sh + 4)) 4)" = 2 ]; then
        symoff=$(le $dbg $((sh + 24)) 8); symsize=$(le $dbg $((sh + 32)) 8)
        strsh=$((shoff + $(le $dbg $((sh + 40)) 4) * 64)); stroff=$(le $dbg $((strsh + 24)) 8)
    fi
done
for ((s = symoff; s < symoff + symsize; s += 24)); do
    [ $(( $(le $dbg $((s + 4)) 1) & 15 )) = 2 ] || continue
    value=$(le $dbg $((s + 8)) 8); size=$(le $dbg $((s + 16)) 8)
    if [ $off -ge $value ] && [ $off -lt $((value + size)) ]; then
        dd if=$dbg bs=1 skip=$((stroff + $(le $dbg $s 4))) count=64 status=none | tr '\0' '\n' | head -1 > out.txt
    fi
done
