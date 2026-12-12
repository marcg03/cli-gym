def slug(s):
    return "-".join(s.lower().split())

def main():
    import sys
    print(slug(" ".join(sys.argv[1:])))
