import os
import sys
import json


def main():
    data = json.loads(sys.argv[1])
    unused = 1
    print(data)


if __name__ == "__main__":
    main()
