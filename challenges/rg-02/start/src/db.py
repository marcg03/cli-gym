import sqlite3

def connect(user, timeout=10):
    print("connecting", user)
    return sqlite3.connect("shop.db", timeout=timeout)
