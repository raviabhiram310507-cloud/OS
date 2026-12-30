#!/usr/bin/env bash
set -eu

# Session 1: Linux File System Navigation & File/Directory Operations
# Demonstrates: man, pwd, ls, cd, mkdir, rmdir, touch, cp, mv, rm, cat, more, head, tail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="$SCRIPT_DIR/lab_workspace"

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"

echo "=== 1. System Info & Current Directory (pwd) ==="
uname -a
pwd

echo ""
echo "=== 2. Manual Page Preview (man) ==="
MANPAGER=cat man ls | head -n 8

echo ""
echo "=== 3. Create & Navigate Directories (mkdir, cd, pwd, ls) ==="
cd "$WORK_DIR"
pwd
mkdir docs projects temp_dir
mkdir -p projects/week1/src
ls -la

echo ""
echo "=== 4. Create Files (touch) & Inspect (cat, more, head, tail) ==="
touch docs/empty.txt
cp "$SCRIPT_DIR/sample_notes.txt" docs/notes.txt
echo "--- cat docs/notes.txt (first check line count) ---"
cat -n docs/notes.txt | head -n 5
echo "--- more (piped output) ---"
more docs/notes.txt </dev/null | head -n 4
echo "--- head -n 3 docs/notes.txt ---"
head -n 3 docs/notes.txt
echo "--- tail -n 3 docs/notes.txt ---"
tail -n 3 docs/notes.txt

echo ""
echo "=== 5. Copy & Move/Rename Files (cp, mv, ls) ==="
cp docs/notes.txt projects/week1/notes_backup.txt
mv docs/empty.txt projects/week1/src/renamed.txt
ls -R "$WORK_DIR"

echo ""
echo "=== 6. Delete Files & Empty Directories (rm, rmdir) ==="
rm projects/week1/notes_backup.txt
rmdir temp_dir
ls -la "$WORK_DIR"
ls -la "$WORK_DIR/projects/week1"

echo ""
echo "All 14 Linux file-system commands completed successfully."
