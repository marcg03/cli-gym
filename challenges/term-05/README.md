# Answer: Detect the terminal's colors in a script

```sh
case ${COLORTERM:-} in
    truecolor|24bit) echo truecolor ;;
    *) if [ "$(tput colors 2>/dev/null || echo 0)" -ge 256 ]; then echo 256; else echo basic; fi ;;
esac
```

- 24-bit support is announced in `COLORTERM`, not in most terminfo entries;
  `tput colors` gives the entry's palette size for `$TERM`.
- helix, tmux and neovim decide the same way, which is why losing COLORTERM
  (over ssh, sudo or a sandbox) washes out their colors.

**Remember:** check `$COLORTERM`, then `tput colors`.
