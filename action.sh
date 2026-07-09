#!/system/bin/sh

/system/bin/settings put global force_fsg_nav_bar 1
CURRENT="$(/system/bin/settings get global force_fsg_nav_bar 2>/dev/null)"

echo "force_fsg_nav_bar=$CURRENT"
