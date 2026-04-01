#!/bin/bash
LOGFILE="/var/log/mysql/error.log"
KEYWORD="error"
COUNT=0

if [ ! -f "$LOGFILE" ]
then
    echo "MySQL log file not found"
    exit 1
fi

while read LINE
do
    echo "$LINE" | grep -i $KEYWORD > /dev/null
    if [ $? -eq 0 ]; then
        COUNT=$((COUNT+1))
    fi
done < $LOGFILE

echo "Total errors found: $COUNT"
echo "Last 5 errors:"
grep -i error $LOGFILE | tail -5
