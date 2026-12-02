#!/bin/sh

/bin/mkdir -p /var/lib/bluetooth
/bin/mkdir -p /opt/lib/bluetooth

if [ -d /opt/secure/lib/bluetooth ]; then
    if cp -r /opt/secure/lib/bluetooth /opt/lib/; then
        rm -r /opt/secure/lib/bluetooth
    else
        echo "bt_original_path_setup: copy /opt/secure/lib/bluetooth -> /opt/lib/ failed (rc=$?), source kept" >&2
    fi
fi
exit 0
