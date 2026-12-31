cat > jobs.py <<'EOF'
class Jobs(gdb.Command):
    """Print the prio of each job in a list: jobs EXPR"""

    def __init__(self):
        super().__init__("jobs", gdb.COMMAND_DATA, gdb.COMPLETE_EXPRESSION)

    def invoke(self, arg, from_tty):
        job = gdb.parse_and_eval(arg)
        while job:
            print(job["prio"])
            job = job["next"]

Jobs()
EOF
