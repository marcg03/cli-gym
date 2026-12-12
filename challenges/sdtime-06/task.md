`report.timer` should start its job Monday to Friday at 08:00 and at 18:00, but
it fires at 08:00 and at 08:18. Fix its `OnCalendar=`.
