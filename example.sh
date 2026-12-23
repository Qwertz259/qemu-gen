# Example is made from https://computernewb.com/wiki/QEMU/Guests/Windows_10
clear
# Name of VM
NAME=win10
# Full QEMU directory path (not needed if you launch in the path)
PATH="/home/user/vms/$NAME"
# Type of QEMU System
SYSTEM="x86_64"
# Which type of machine, pc or q35. You can also add some arguments.
MACHINE="q35"
# CPU Model, host is best for native x86. max is best for emulating architectures that isnt the architecture of your CPU.
CPU="host"
# How much cores, threads or sockets your VM has.
SMP="sockets=1,cores=2,threads=2"
# How much RAM allocated to your VM.
MEM="4G"
# Emulation acceleration. KVM is best for Linux, WHPX is best for windows.
ACCEL="kvm"
# IMPORTANT CONFIGS START HERE (probably)
# Drive file with arguments (example is for qcow2 drives). IO Uring is the best for Linux.
DRIVE="$PATH/a.qcow2,format=qcow2,if=virtio,cache=none,aio=io_uring"
# Devices needed in the VM.
DEVICE="-device qemu-xhci -device usb-tablet -device virtio-gpu -device ich9-intel-hda -device hda-output,audiodev=snd0"
# Network config (for -netdev)
NETDEV="user,id=wifi -device e1000,netdev=wifi"
# Optional, Set MAC Address
# MAC=c0:11:ab:69:42:01
# Network config (for -nic)
NIC="user,model=e1000"
# QEMU Monitor settings. You can either use TCP Ports or Unix ports.
MONITOR="stdio"
# CDROM Path
CDROM="$PATH/a.iso"
# Sound settings
AUDIO="pipewire,id=snd0,out.name=vm1_sink,out.buffer-length=10000"
# EXtra commands
EXTRA="-display none"
# BIOS File (optional)
BIOS="$PATH/OVMF.fd"
# VNC Connection Settings. You can use TCP Ports or Unix ports.
VNC=":12"

# The command is generated here, feel free to change the template.
QEMUCMD="qemu-system-$SYSTEM -M $MACHINE -name $NAME -cpu $CPU -smp $SMP -m $MEM -accel $ACCEL -drive file=$DRIVE -nic $NIC -monitor $MONITOR -cdrom $CDROM -audiodev $AUDIO $DEVICE $EXTRA -bios $BIOS -vnc $VNC"
echo $QEMUCMD > qemucmd.log
echo $QEMUCMD
