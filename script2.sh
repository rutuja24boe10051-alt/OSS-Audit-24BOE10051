#!/bin/bash
PACKAGE="mysql-server"

if dpkg -l | grep -q $PACKAGE
then
    echo "$PACKAGE is installed"
    dpkg -l | grep $PACKAGE | awk '{print $2,$3}'
else
    echo "$PACKAGE is NOT installed"
fi

case $PACKAGE in
mysql-server)
echo "MySQL: open source relational database"
;;
apache2)
echo "Apache: web server"
;;
git)
echo "Git: version control system"
;;
python3)
echo "Python: programming language"
;;
esac
