# Software Installation & Scripting Project

## Student Information
- **Name:** Rutuja Ravindra Bawiskar
- **Roll Number:** 24Boe10051

## Chosen Software
MySQL (Relational Database Management System)

---

## Scripts Description

### Script 1: system_identity.sh — System Identity Report (Unit 1 & 2)
**Purpose:** Creates a welcome screen displaying Linux system information

**Concepts Used:** variables, echo, command substitution ($()), basic output formatting

---

### Script 2: foss_inspector.sh — FOSS Package Inspector (Unit 2)
**Purpose:** Checks if MySQL is installed and displays its version and description

**Concepts Used:** if-then-else, case statement, dpkg -l, pipe with grep

---

### Script 3: disk_auditor.sh — Disk and Permission Auditor (Unit 2)
**Purpose:** Audits important system directories for disk usage and permissions

**Concepts Used:** for loop, du, ls -ld, awk for field extraction

---

### Script 4: log_analyzer.sh — Log File Analyzer (Units 2 & 5)
**Purpose:** Analyzes a log file and counts error/warning occurrences

**Concepts Used:** while read loop, if-then, counter variables, command-line arguments ($1)

---

### Script 5: manifesto_generator.sh — Open Source Manifesto Generator (Unit 5)
**Purpose:** Creates a personalized open source philosophy statement

**Concepts Used:** read for user input, string concatenation, writing to file with >, date command

---

## Dependencies

| Dependency | Installation Command |
|------------|---------------------|
| MySQL | `sudo apt install mysql-server -y` |
| lsb-release | `sudo apt install lsb-release -y` |

---

## Complete Script Code

### Script 1: system_identity.sh
```bash
#!/bin/bash
echo "========================================="
echo "       WELCOME TO LINUX SYSTEM"
echo "========================================="

DISTRO=$(lsb_release -ds 2>/dev/null || cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)
KERNEL=$(uname -r)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
CURRENT_DATE=$(date "+%A, %B %d, %Y %I:%M:%S %p")

echo "Linux Distribution: $DISTRO"
echo "Kernel Version: $KERNEL"
echo ""
echo "Current User: $USER_NAME"
echo "Home Directory: $HOME_DIR"
echo ""
echo "System Uptime: $UPTIME"
echo "Current Date/Time: $CURRENT_DATE"
echo ""
echo "Open Source License: GNU General Public License (GPL)"
echo "This operating system is distributed under the GPL,"
echo "which grants users freedom to run, study, share, and modify the software."
echo "========================================="
#!/bin/bash
echo "========================================="
echo "     FOSS PACKAGE INSPECTOR"
echo "========================================="

PACKAGE_NAME="mysql-server"

echo "Checking if $PACKAGE_NAME is installed..."

if dpkg -l | grep -q "^ii  $PACKAGE_NAME"; then
    echo ""
    echo "✓ $PACKAGE_NAME is installed!"
    VERSION=$(dpkg -l | grep "$PACKAGE_NAME" | awk '{print $3}')
    echo "Version: $VERSION"
    echo ""
    
    case $PACKAGE_NAME in
        "mysql-server")
            echo "Package: mysql-server"
            echo "Description: MySQL is a popular open-source relational database"
            echo "management system (RDBMS) that uses Structured Query Language (SQL)."
            echo "It is widely used for web applications and data storage."
            ;;
        *)
            echo "Package: $PACKAGE_NAME"
            echo "Description: An open-source software package installed on this system."
            ;;
    esac
else
    echo ""
    echo "✗ $PACKAGE_NAME is NOT installed."
    echo "You can install it using: sudo apt install $PACKAGE_NAME -y"
fi
echo "========================================="
#!/bin/bash
echo "========================================="
echo "   DISK AND PERMISSION AUDITOR"
echo "========================================="

DIRECTORIES=("/etc" "/var" "/home" "/tmp" "/usr" "/opt")

printf "%-20s %-12s %-10s %s\n" "Directory" "Size" "Owner" "Permissions"
echo "----------------------------------------------------"

for DIR in "${DIRECTORIES[@]}"; do
    if [ -d "$DIR" ]; then
        SIZE=$(du -sh "$DIR" 2>/dev/null | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" 2>/dev/null | awk '{print $3}')
        PERMISSIONS=$(ls -ld "$DIR" 2>/dev/null | awk '{print $1}')
        printf "%-20s %-12s %-10s %s\n" "$DIR" "$SIZE" "$OWNER" "$PERMISSIONS"
    else
        printf "%-20s %-12s %-10s %s\n" "$DIR" "N/A" "N/A" "Directory not found"
    fi
done

echo "----------------------------------------------------"
echo "Audit completed."
echo "========================================="
#!/bin/bash
if [ $# -eq 0 ]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

LOGFILE=$1

if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' not found!"
    exit 1
fi

echo "========================================="
echo "     LOG FILE ANALYZER"
echo "========================================="
echo "Analyzing: $LOGFILE"
echo "-----------------------------------------"

ERROR_COUNT=0
WARNING_COUNT=0
FAILED_COUNT=0
TOTAL_LINES=0

while IFS= read -r line; do
    TOTAL_LINES=$((TOTAL_LINES + 1))
    
    if echo "$line" | grep -qi "ERROR"; then
        ERROR_COUNT=$((ERROR_COUNT + 1))
    fi
    if echo "$line" | grep -qi "WARNING"; then
        WARNING_COUNT=$((WARNING_COUNT + 1))
    fi
    if echo "$line" | grep -qi "FAILED"; then
        FAILED_COUNT=$((FAILED_COUNT + 1))
    fi
done < "$LOGFILE"

echo "Found $ERROR_COUNT lines containing: ERROR"
echo "Found $WARNING_COUNT lines containing: WARNING"
echo "Found $FAILED_COUNT lines containing: FAILED"
echo "-----------------------------------------"
echo "Total lines analyzed: $TOTAL_LINES"
echo "Lines with issues: $((ERROR_COUNT + WARNING_COUNT + FAILED_COUNT))"
echo "========================================="
#!/bin/bash
echo "========================================="
echo "   OPEN SOURCE MANIFESTO GENERATOR"
echo "========================================="
echo "This script will create your personal open source philosophy."
echo ""

echo "Question 1: What does open source mean to you?"
read -r ANSWER1

echo ""
echo "Question 2: Why is collaboration important in software development?"
read -r ANSWER2

echo ""
echo "Question 3: What impact do you hope to make with open source?"
read -r ANSWER3

FILENAME="open_source_manifesto_$(date +%Y%m%d_%H%M%S).txt"

cat > "$FILENAME" << EOF
=========================================
    OPEN SOURCE PHILOSOPHY STATEMENT
=========================================
Generated by: $USER
Date: $(date "+%A, %B %d, %Y at %I:%M:%S %p")

My Open Source Manifesto:
--------------------------------------------------

Open source, to me, means $ANSWER1.

I believe collaboration is important because $ANSWER2.

Through open source, I hope to $ANSWER3.

--------------------------------------------------
This statement reflects my commitment to the principles
of free and open-source software (FOSS).
--------------------------------------------------
EOF

echo ""
echo "========================================="
echo "Your manifesto has been created!"
echo "Saved to: $FILENAME"
echo "========================================="
