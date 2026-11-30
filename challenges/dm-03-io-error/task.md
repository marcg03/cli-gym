Reading all of `/dev/mapper/data` fails with "Input/output error", yet `/dev/vda`
under it is healthy. Make `/dev/mapper/data` map all of `/dev/vda`, without
removing it.
