// A kernel module that refuses to load without its firmware file, gym/ledger.bin.
#include <linux/module.h>
#include <linux/firmware.h>
#include <linux/platform_device.h>

static struct platform_device *pdev;

static int __init ledger_init(void)
{
	const struct firmware *fw;
	int err;

	pdev = platform_device_register_simple("ledger", -1, NULL, 0);
	if (IS_ERR(pdev))
		return PTR_ERR(pdev);
	err = request_firmware(&fw, "gym/ledger.bin", &pdev->dev);
	if (err) {
		dev_err(&pdev->dev, "cannot load firmware gym/ledger.bin (%d)\n", err);
		platform_device_unregister(pdev);
		return err;
	}
	dev_info(&pdev->dev, "firmware loaded, %zu bytes\n", fw->size);
	release_firmware(fw);
	return 0;
}

static void __exit ledger_exit(void)
{
	platform_device_unregister(pdev);
}

module_init(ledger_init);
module_exit(ledger_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("gym: needs the firmware gym/ledger.bin");
MODULE_FIRMWARE("gym/ledger.bin");
