The services of `customers.slice` and `batch.slice` both want the whole CPU. When both are
busy, `customers.slice` should get three times as much CPU as `batch.slice`. When only one is
busy, it may use everything. Do it now, on the running slices.
