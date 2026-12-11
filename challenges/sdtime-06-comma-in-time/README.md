# Answer: A timer fires at 08:18

```ini
OnCalendar=Mon..Fri 08,18:00
```

- `08:00,18:00` is not two times: commas list values within one field, so it
  reads as hour `08`, minutes `00,18`. `systemd-analyze calendar` shows the
  normalized form: `08:00,18:00` there means minute 00 or 18.
- Two `OnCalendar=` lines (`Mon..Fri 08:00` and `Mon..Fri 18:00`) work too.

**Remember:** a comma lists values inside one field only.
