import os
from db import connect

TIMEOUT = 30

def login(user):
    # TODO: rate limit
    return connect(user, timeout=TIMEOUT)
