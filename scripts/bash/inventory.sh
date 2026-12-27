#!/bin/bash
# Prints one CSV line about this Ubuntu machine.
# Columns: Hostname,OS,CPU,RAM_GB,Disk_GB,Date

export LC_ALL=C          # numbers with a dot, command output in English
. /etc/os-release        # this file gives us the variable PRETTY_NAME

host=$(hostname)
cpu=$(lscpu | sed -n 's/^ *Model name: *//p' | head -n 1)
if [ -z "$cpu" ] || [ "$cpu" = "-" ]; then
    # ARM virtual machines have no model name, so take the vendor instead
    cpu="$(lscpu | sed -n 's/^Vendor ID: *//p') $(uname -m)"
fi
ram=$(free -m | awk '/^Mem:/ {printf "%.1f", $2 / 1024}')
disk=$(df -m / | awk 'NR==2 {printf "%.1f", $2 / 1024}')
today=$(date +%F)

echo "\"$host\",\"$PRETTY_NAME\",\"$cpu\",\"$ram\",\"$disk\",\"$today\""
