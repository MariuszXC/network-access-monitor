# Network Access Monitor

## Description
This project defines a systemd service to monitor network accesibility.
If connectivity problems are detected the monitoring script will attempt 
to reboot the router (OpenWRT-based in my case) which should bring the 
connection back.

My use case is a computer (running a Home Assistant) in a remote location, 
behind an OpenWRT based router, connected by a unreliable GSM link.

Monitoring is done by infrequently pinging a well-known public IP address. 
After a number of detected consecutive ping failures, the link is assumed 
to be down and an action is triggered to hopefully bring it back.

## Installation
1. Clone the repository.
2. Copy 'network-access-monitor.sh' into your home directory, 
   or choose another location and adjust service definition file accordingly.
3. Read comments in network-access-monitor.sh and configure passwordless ssh login
   for root into your OpenWRT router, as well as pick a suitable IP address to ping.
4. Copy 'network-access-monitor.service' into /etc/systemd/system/
5. In network-access-monitor.service replace USER and GROUP accordingly.
6. Make sure 'screen' command is installed. Install if necessary 
   ('sudo apt install screen' or its equivalent for your distribution).

## Usage

### Do the following steps once to enable the service
1. sudo systemctl daemon-reload
2. sudo systemctl enable network-access-monitor.service
3. sudo systemctl start network-access-monitor.service

Verify that service is active with 'systemctl status network-access-monitor.service'.
It should persist across reboots.

### To monitor the output from the script
Connect to the script's screen session using 'screen -r'. 
Detach from it using Ctrl-a d sequence ('man screen' for help).

## Contributing
This monitoring service is tested and working, but all corrections
and improvements are welcome. Just keep in mind the use case and scope.

