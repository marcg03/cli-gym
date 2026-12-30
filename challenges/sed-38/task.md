Each line of `requests.log` holds one number, a response time. This command
should print only that number for each line, but it prints only its last digit:

```sh
sed -E 's/.*([0-9]+) ms.*/\1/' requests.log
```

Fix it and save the numbers, one per line, to `out.txt`.
