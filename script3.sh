#!/bin/bash
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "Directory Report"
echo "----------------"

for DIR in "${DIRS[@]}"
do
    if [ -d "$DIR" ]
    then
        PERMISSION=$(ls -ld $DIR | awk '{print $1,$3,$4}')
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        echo "$DIR -> $PERMISSION | Size: $SIZE"
    fi
done

echo ""
echo "MySQL config directory check"
MYSQL_DIR="/etc/mysql"

if [ -d "$MYSQL_DIR" ]
then
    ls -ld $MYSQL_DIR
else
    echo "MySQL config not found"
fi
