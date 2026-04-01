#!/bin/bash
echo "Open Source Manifesto Generator"

read -p "Name one open-source tool: " TOOL
read -p "Freedom means (one word): " FREEDOM
read -p "Something you would build and share: " BUILD

DATE=$(date)
OUTPUT="manifesto.txt"

echo "On $DATE, I believe open source tools like $TOOL represent $FREEDOM." > $OUTPUT
echo "I want to build $BUILD and share it freely with the world." >> $OUTPUT

echo ""
echo "Manifesto created:"
cat $OUTPUT
