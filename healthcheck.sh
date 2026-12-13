#!/bin/bash

# Check whether Apache2 and Cron services are active

failures=0

for service in apache2 cron
do
    DATE=$(date '+%F %T')

    if systemctl is-active --quiet "$service"
    then
        echo "$DATE OK $service"
    else
        echo "$DATE FAIL $service"
        failures=$((failures + 1))
    fi
done

if [ "$failures" -eq 0 ]
then
    exit 0
else
    exit 1
fi
# Status check feature added for final project
