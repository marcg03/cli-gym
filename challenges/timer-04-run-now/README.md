# Answer: Run a timer's job now

```sh
systemctl start cleanup.service
```

- The timer only triggers its service. Starting the service runs the job
  immediately and leaves the timer schedule as it is.

**Remember:** run the timer's `.service` by hand.
