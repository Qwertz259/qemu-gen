# Do this after running your qemu command generator. AND RUN THIS WITH SUDO
# Path of your qemu-gen directory
PATH="/home/user/qemu-gen"
# Your VM name for differentiating the services
NAME="win10"
# Service name
SRV_NAME="qemu@$NAME"
# Your user to run QEMU (like your own user)
USR=user
QEMU_PARAMS=$(cat "$PATH/qemucmd.log" | tr '\n' ' ' | sed 's/\\ / /g' | xargs)

# Makes the service.
cat <<EOF > "/etc/systemd/system/$SRV_NAME.service
[Unit]
Description=QEMU VM $NAME
After=network.target

[Service]
Type=simple
User="$USR"
ExecStart="$QEMU_PARAMS"
TimeoutStopSec=60
KillMode=mixed
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# Reloads systemctl
systemctl daemon-reload
echo "QEMU service $SRV_NAME has been made."
