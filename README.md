# qemu-gen
A command generator for QEMU
# How to use it
Just copy/edit example.sh and edit the variables you want. 
If required, you can edit the QEMU command template.
Run a command to make it executable for Linux "sudo chmod +x example.sh"
Run it.
It will paste the command in your terminal and make a qemucmd.log file.
# Make a systemd service
It is quite easy actually.
Just copy/edit example-systemd-service.sh
Edit the variables you need and, if you want, edit the systemd service template
Run the command to make it executable for Linux "sudo chmod +x example-systemd-service.sh"
MAKE SURE YOU RAN THE OTHER SH FILE FOR MAKING QEMU COMMAND.
Run the sh file as sudo.
It will make a service and tell you the name of the service.
