#!/bin/sh
 
/bin/mkdir -p /var/lib/bluetooth
/bin/mkdir -p /opt/secure/lib/bluetooth
 
if [ -d /opt/lib/bluetooth ]; then
    if cp -r /opt/lib/bluetooth /opt/secure/lib/; then
        rm -r /opt/lib/bluetooth
    else
        echo "bt_secure_path_setup: copy /opt/lib/bluetooth -> /opt/secure/lib/ failed (rc=$?), source kept" >&2
    fi
fi
exit 0
