cat > colors.sh <<'EOF'
#!/usr/bin/env bash
case ${COLORTERM:-} in
    truecolor|24bit) echo truecolor ;;
    *) if [ "$(tput colors 2>/dev/null || echo 0)" -ge 256 ]; then echo 256; else echo basic; fi ;;
esac
EOF
