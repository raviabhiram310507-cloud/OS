#!/usr/bin/env bash
set -eu

# Session 2 - Task 2 (Part A): Process Monitoring & Control
# Demonstrates: ps, top, kill, jobs, bg, fg

echo "=== 1. Process Listing (ps) ==="
ps
ps -ef | head -n 10

echo ""
echo "=== 2. Process Monitor Snapshot (top -b -n 1) ==="
top -b -n 1 | head -n 12

echo ""
echo "=== 3. Job Control & Signals (jobs, bg, fg, kill) ==="
set -m
sleep 300 &
bg_pid=$!
echo "Started background sleep PID=$bg_pid"
jobs -l
kill -STOP "$bg_pid"
sleep 0.3
jobs
bg %1
sleep 0.2
jobs
# Note: 'fg %1' brings job 1 to the foreground interactively (Ctrl+C terminates it).
# Terminating cleanly via kill for non-interactive verification:
kill "$bg_pid"
wait "$bg_pid" 2>/dev/null || true
echo "Terminated PID=$bg_pid"
jobs

echo ""
echo "Session 2 Task 2 process commands (ps, top, kill, jobs, bg, fg) completed successfully."
