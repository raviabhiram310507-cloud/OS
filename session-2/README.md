# Session 2 — File Permissions, Process Commands & Shell Scripting

Logs into an **Ubuntu Linux** environment (via **WSL 2**) and completes both **Task 1** and **Task 2** from the OS Lab Manual:

- **Task 1 (File Permissions & Ownership):** `ls -l`, `chmod` (symbolic & octal), `chown`, `umask`, and verifying read (`r`), write (`w`), and execute (`x`) access effects
- **Task 2 (Process Management & Shell Scripting):** `ps`, `top`, `kill`, `jobs`, `bg`, `fg`, and an automated file-management shell script (`file_management.sh`) using variables, conditions, and loops

## Command Reference

| Command | Purpose | Example |
| --- | --- | --- |
| `ls -l` | Inspect file permissions, owner, group, size, and date | `ls -l file1.txt` |
| `chmod` | Change permissions using symbolic or octal mode | `chmod 754 file1.txt` |
| `chown` | Change file owner and/or group (requires `sudo`) | `sudo chown root:root file1.txt` |
| `umask` | Set default permission mask for new files and directories | `umask 077` |
| `ps` | Display active processes | `ps -ef` |
| `top` | Real-time CPU, memory, and process monitor | `top -b -n 1` |
| `kill` | Send a signal (`TERM`, `STOP`, `KILL`) to a PID | `kill 494` |
| `jobs` | List background and stopped jobs in the current shell | `jobs -l` |
| `bg` / `fg` | Resume a stopped job in background / bring to foreground | `bg %1` / `fg %1` |

## Project Structure

```text
.
├── permissions_lab.sh                          # Task 1 [2(1)] Bash script (ls -l, chmod, chown, umask)
├── process_lab.sh                              # Task 2 [2(2)] Bash script (ps, top, kill, jobs, bg, fg)
├── file_management.sh                          # Task 2 [2(2)] automated .txt backup script
├── test_session2.py                            # Automated unittest suite (4/4 tests in WSL Ubuntu)
├── File_Permissions_Ownership_Report.docx      # Session 2(1) report (Word) with screenshots 01–03
├── File_Permissions_Ownership_Report.pdf       # Session 2(1) report (PDF)
├── Process_Commands_Shell_Scripting_Report.docx # Session 2(2) report (Word) with screenshots 04–06
├── Process_Commands_Shell_Scripting_Report.pdf  # Session 2(2) report (PDF)
├── screenshots/                                # 6 Ubuntu terminal screenshots (01–06)
└── README.md
```

## Documentation

- **Session 2(1) — File Permissions & Ownership:**
  - [File_Permissions_Ownership_Report.docx](File_Permissions_Ownership_Report.docx)
  - [File_Permissions_Ownership_Report.pdf](File_Permissions_Ownership_Report.pdf)
- **Session 2(2) — Process Commands & Shell Scripting:**
  - [Process_Commands_Shell_Scripting_Report.docx](Process_Commands_Shell_Scripting_Report.docx)
  - [Process_Commands_Shell_Scripting_Report.pdf](Process_Commands_Shell_Scripting_Report.pdf)

## Getting Started (Command Prompt + WSL Ubuntu)

Run the Session 2 scripts and unit tests:

```cmd
cd "C:\Users\ABHIRAM\Downloads\OS\session-2"
wsl -d Ubuntu bash permissions_lab.sh
wsl -d Ubuntu bash process_lab.sh
python -m unittest discover -v
```

Run the automated file-management script with custom source and backup folders:

```cmd
wsl -d Ubuntu bash file_management.sh Source Backup
```

## Terminal Screenshots

1. **Inspecting & Changing Permissions (`ls -l`, `chmod` symbolic & octal)**

   ![chmod symbolic and octal](screenshots/01_chmod_symbolic_octal.png)

2. **Effect of Read, Write & Execute Access (`r`, `w`, `x`)**

   ![rwx permission effects](screenshots/02_rwx_effects.png)

3. **Ownership (`id`, `chown`) & Default Mask (`umask`)**

   ![ownership and umask](screenshots/03_ownership_and_umask.png)

4. **Monitoring Processes (`ps`, `top`)**

   ![ps and top](screenshots/04_ps_and_top.png)

5. **Job Control & Signals (`jobs`, `bg`, `fg`, `kill`)**

   ![jobs bg fg kill](screenshots/05_jobs_bg_fg_kill.png)

6. **Automated File Management Script (`file_management.sh`)**

   ![file_management.sh execution](screenshots/06_file_management_script.png)
