pkaction --verbose --action-id org.freedesktop.systemd1.manage-units | awk -F': *' '/implicit active/ { print $2 }' > out.txt
