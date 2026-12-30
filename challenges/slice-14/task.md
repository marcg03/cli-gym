The services `api` and `noise` both keep the CPU busy. `api` has `CPUWeight=1000` and `noise` the
default of 100, yet each gets half. Make `api` get at least 5 times as much CPU as `noise`,
without capping `noise`.
