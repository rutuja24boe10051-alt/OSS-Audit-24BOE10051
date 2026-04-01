#!/bin/bash
STUDENT_NAME="Rutuja"
SOFTWARE="MySQL"

KERNEL=$(uname -r)
DISTRO=$(lsb_release -d | cut -f2)
USER=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
DATE=$(date)

echo "----------------------------"
echo "Open Source Audit"
echo "Student: $STUDENT_NAME"
echo "Software: $SOFTWARE"
echo "----------------------------"

echo "Linux Distro: $DISTRO"
echo "Kernel Version: $KERNEL"
echo "Current User: $USER"
echo "Home Directory: $HOME_DIR"
echo "System Uptime: $UPTIME"
echo "Date: $DATE"

echo "Linux is licensed under GPL"
