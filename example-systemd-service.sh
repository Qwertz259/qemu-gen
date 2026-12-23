# Do this after running your qemu command generator. AND RUN THIS WITH SUDO
# Path of your qemu-gen directory
dir="/home/user/qemu-gen"
# Your VM name for differentiating the services
vm="win10"
# Service name
service_name="qemu@$NAME"
QEMU_PARAMS=$(cat "$PATH/qemucmd.log" | tr '\n' ' ' | sed 's/\\ / /g' | xargs)

# Makes the service.
cat <<EOF > "/etc/systemd/system/$service_name.service
[Unit]
Description=QEMU VM $NAME
After=network.target

[Service]
Type=simple
ExecStart=$QEMU_PARAMS
TimeoutStopSec=60
KillMode=mixed
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# Reloads systemctl
systemctl daemon-reload
echo "QEMU service $service_name has been made."
