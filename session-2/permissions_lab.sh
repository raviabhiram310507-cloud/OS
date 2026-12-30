#!/usr/bin/env bash
set -eu

# Session 2 - Task 1: File Permissions & Ownership
# Demonstrates: ls -l, chmod (symbolic and octal), chown, umask
# Uses /tmp (native Linux ext4) so real POSIX rwx permissions and umask apply.

WORK_DIR="/tmp/os_s2_permissions_work"
rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

echo "=== 1. Initial File & ls -l ==="
echo "Welcome to Operating Systems Lab" > file1.txt
ls -l file1.txt

echo ""
echo "=== 2. Symbolic & Octal chmod ==="
chmod 644 file1.txt; ls -l file1.txt
chmod u+x file1.txt; ls -l file1.txt
chmod g+w file1.txt; ls -l file1.txt
chmod o-r file1.txt; ls -l file1.txt
chmod 755 file1.txt; ls -l file1.txt
chmod 754 file1.txt; ls -l file1.txt
chmod 600 file1.txt; ls -l file1.txt

echo ""
echo "=== 3. Effect of Read (r), Write (w), Execute (x) ==="
chmod 200 file1.txt
cat file1.txt 2>&1 || true
chmod u+r file1.txt
cat file1.txt

chmod 444 file1.txt
(echo "New Line" >> file1.txt) 2>&1 || true
chmod u+w file1.txt
echo "New Line" >> file1.txt
cat file1.txt

printf '#!/bin/bash\necho "Welcome to OS Lab"\n' > hello.sh
chmod 644 hello.sh
./hello.sh 2>&1 || true
chmod u+x hello.sh
./hello.sh

echo ""
echo "=== 4. Ownership Info & chown ==="
whoami
id
id -gn
groups
ls -l file1.txt
if command -v sudo >/dev/null 2>&1 && sudo -n true 2>/dev/null; then
    sudo chown root:root file1.txt
    ls -l file1.txt
    sudo chown "$USER:$(id -gn)" file1.txt
    ls -l file1.txt
else
    echo "[Note: 'sudo chown root:root file1.txt' requires interactive sudo password]"
fi

echo ""
echo "=== 5. Default Permissions with umask ==="
original_umask=$(umask)
echo "original_umask=$original_umask"
umask -S
umask 022
touch sample1.txt; mkdir Folder1
ls -ld sample1.txt Folder1
umask 077
touch sample2.txt; mkdir Folder2
ls -ld sample2.txt Folder2
umask "$original_umask"

cd ~
rm -rf "$WORK_DIR"
echo ""
echo "Session 2 Task 1 (ls -l, chmod, chown, umask) completed successfully."
