The service `pool` should run 10 worker processes (`sleep infinity`), but it never gets
there. Its log says `fork: retry: Resource temporarily unavailable`. Fix it.
