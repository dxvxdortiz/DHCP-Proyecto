#!/bin/bash
set -xeu
apt-get update
apt-get install -y isc-dhcp-server

cp /etc/dhcp/dhcpd.conf /etc/dhcp/dhcpd.conf.bak
cp -f /vagrant/vendor/dhcpd.conf /etc/dhcp/dhcpd.conf

dhcpd -t -cf /etc/dhcp/dhcpd.conf

systemctl restart isc-dhcp-server
