`configuration.nix` defines a `report` service. Make it run every day at 06:00,
without writing a timer unit yourself.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here.)
