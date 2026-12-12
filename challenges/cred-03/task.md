`/root/drop.py` drops from root to `alice` (uid 1000, group `users`) before it
runs untrusted code, yet that code can get root back. Fix the lines that drop
privileges, above the `# untrusted code` line, so that it can't.
