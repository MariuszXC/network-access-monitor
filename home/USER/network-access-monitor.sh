#!/bin/bash

failscount=0
maxfails=3
retryseconds=600

# 8.8.8.8 is an IP address of a Google DNS server.
# Replace with something else if necessary.

function test_connection {
	ping -i5 -c1 -q -W3 8.8.8.8 > /dev/null
#	return 1	# for testing, reduce retryseconds for a quicker test
	return $?
}


# 192.168.0.1 is a default IP address of your OpenWRT router.
# Adjust it to your network settings if necessary.
#
# For the reset_connection function to work you must be able
# to ssh into your router as root without a password.
# See OpenWRT docs how to configure ssh key access for root.

function reset_connection {
	echo -n "RESETTING CONNECTION "
	ssh root@192.168.0.1 "sync; sync; reboot"
}


while true
do
	test_connection

	if [ $? -eq 0 ] ; then
		let failscount=0
  		echo -n "OK     "
	else
		let failscount++
  		echo -n "FAIL $failscount "
		if [ $failscount -eq $maxfails ] ; then
			let failscount=0
			reset_connection
		fi
	fi

	date
	sleep $retryseconds
done
