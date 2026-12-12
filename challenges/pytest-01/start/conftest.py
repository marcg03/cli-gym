import pathlib

def pytest_runtest_setup(item):
    with pathlib.Path("ran.txt").open("a") as f:
        f.write(item.name + "\n")
