#!/bin/sh
# Simple tcpdump wrapper used inside the logger container.
# It writes a pcap to /var/log/sandbox. The file is overwritten on restart.
set -e
mkdir -p /var/log/sandbox
echo "[capture] Starting tcpdump, writing to /var/log/sandbox/capture.pcap"
exec tcpdump -i any -w /var/log/sandbox/capture.pcap
