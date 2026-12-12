// A kernel module that logs a warning with a call trace when it loads.
#include <linux/module.h>

static noinline void ledger_flush(int pending)
{
	WARN(pending > 0, "ledger: %d entries out of sync\n", pending);
}

static int __init ledger_init(void)
{
	ledger_flush(3);
	return 0;
}

static void __exit ledger_exit(void) { }

module_init(ledger_init);
module_exit(ledger_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("gym: warns with a call trace on load");
