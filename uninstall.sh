#!/system/bin/sh

# Leave the device in the stock/default navigation setting when the module is
# removed. Disabling the module does not run this script.
/system/bin/settings put global force_fsg_nav_bar 0
