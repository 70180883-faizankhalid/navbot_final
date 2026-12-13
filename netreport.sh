#!/bin/bash

# Report network information and test server connectivity

failures=0

echo "Hostname: $(hostname)"
echo "IP Addresses: $(hostname -I)"

GATEWAY=$(ip route | awk '/default/ {print $3; exit}')

echo "Default Gateway: $GATEWAY"

echo ""
echo "Network Connectivity Checks:"

if [ -n "$GATEWAY" ] && ping -c 1 -W 2 "$GATEWAY" > /dev/null 2>&1; then
    echo "OK: Gateway"
else
    echo "FAIL: Gateway"
    failures=$((failures + 1))
fi

if ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1; then
    echo "OK: 8.8.8.8"
else
    echo "FAIL: 8.8.8.8"
    failures=$((failures + 1))
fi

if getent hosts google.com > /dev/null 2>&1; then
    echo "OK: google.com"
else
    echo "FAIL: google.com"
    failures=$((failures + 1))
fi

echo ""
echo "Listening TCP Sockets:"
ss -tln | tail -n +2 | wc -l

echo ""
echo "Port 22:"
if ss -tln | grep -q ":22 "; then
    echo "OK: Port 22 is listening"
else
    echo "FAIL: Port 22 is not listening"
    failures=$((failures + 1))
fi

echo ""
echo "Port 80:"
if ss -tln | grep -q ":80 "; then
    echo "OK: Port 80 is listening"
else
    echo "FAIL: Port 80 is not listening"
    failures=$((failures + 1))
fi

if [ "$failures" -eq 0 ]; then
    exit 0
else
    exit 1
fi
