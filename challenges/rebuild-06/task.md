Add the kernel parameter `nowatchdog` to this NixOS system. A kernel parameter
only takes effect at boot, so make the new system the one the machine boots
next, without activating it now.

(The VM has no network: the expected system is already built.)
