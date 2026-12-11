systemd-analyze calendar --iterations=3 --base-time='2026-01-01 00:00 UTC' '*-*-1,15 12:00' |
  sed -n 's/^ *\(Next elapse\|Iteration #[0-9]*\): //p' > out.txt
