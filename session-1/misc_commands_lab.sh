#!/usr/bin/env bash
set -eu

# Session 1 - Task 2: Miscellaneous Linux Commands, Redirection & Pipes
# Demonstrates: date, cal, who, whoami, echo, clear, history, wc, sort, grep, find, >, >>, |

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="$SCRIPT_DIR/misc_workspace"

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR/subdir"
cd "$WORK_DIR"

echo "=== 1. System Info Commands (date, cal, who, whoami, echo, clear, history) ==="
date
date "+%d-%m-%Y"
date "+%H:%M:%S"
date "+%A"
if command -v cal >/dev/null 2>&1; then
    cal 11 2026
else
    echo "[Note: 'cal' not installed; showing Python calendar fallback — install with: sudo apt install ncal]"
    python3 -c "import calendar; print(calendar.month(2026, 11))"
fi
who || true
whoami
echo "Welcome to Operating Systems Lab"
echo -e "Name\tBranch"

# clear is safe only when a TTY is present; avoid failing non-interactively
if [ -t 1 ]; then
    clear
else
    echo "[clear skipped in non-interactive run; Ctrl+L clears the terminal screen]"
fi

# Enable history in non-interactive shell for demonstration
set -o history
history -c
history -s "pwd"
history -s "ls -la"
history -s "date"
history -s "whoami"
history -s "history 5"
history 5

echo ""
echo "=== 2. Sample Files & Word Count (wc) ==="
printf "Welcome to Linux\nOperating Systems Lab\nLearning Linux Commands\n" > file1.txt
printf "Mango\nApple\nOrange\nBanana\nApple\n" > fruits.txt
printf "50\n10\n30\n20\n40\n" > numbers.txt
printf "Ravi CSE\nPriya AIML\nRahul CSE\nAnjali ECE\nKiran AIML\n" > students.txt

wc file1.txt
wc -l file1.txt
wc -w file1.txt
wc -c file1.txt
wc -L file1.txt

echo ""
echo "=== 3. Sorting (sort) ==="
sort fruits.txt
sort -r fruits.txt
sort -u fruits.txt
sort -n numbers.txt
sort -nr numbers.txt

echo ""
echo "=== 4. Pattern Search (grep) & File Search (find) ==="
grep "CSE" students.txt
grep -i "cse" students.txt
grep -n "CSE" students.txt
grep -c "CSE" students.txt
grep -v "CSE" students.txt

find . -name "*.txt" | sort
find . -type f | sort
find . -type d | sort

echo ""
echo "=== 5. Output Redirection (>, >>) & Pipes (|) ==="
date > output.txt
whoami >> output.txt
pwd >> output.txt
cat output.txt

ls | wc -l
cat fruits.txt | sort -u | head -n 3
grep "CSE" students.txt | wc -l
cat students.txt | grep "CSE" > cse_students.txt
cat students.txt | grep "AIML" >> cse_students.txt
cat cse_students.txt

echo ""
echo "All 11 miscellaneous commands, redirection (>, >>), and pipes (|) completed successfully."
