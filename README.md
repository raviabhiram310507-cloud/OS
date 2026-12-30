# Operating Systems (OS)

Coursework, Linux shell labs, and operating system exercises organized by session folders.

## Sessions

| Session | Topic | Folder | Documentation | Branch |
| --- | --- | --- | --- | --- |
| **Session 1 — 1(1)** | Linux Commands & File System Navigation | [session-1/](session-1/) | [DOCX](session-1/Linux_Commands_Lab_Report.docx) · [PDF](session-1/Linux_Commands_Lab_Report.pdf) · [Screenshots](session-1/screenshots/) | `main` |
| **Session 1 — 1(2)** | Miscellaneous Commands, Redirection & Pipes | [session-1/](session-1/) | [DOCX](session-1/Misc_Commands_Redirection_Pipes_Report.docx) · [PDF](session-1/Misc_Commands_Redirection_Pipes_Report.pdf) · [Screenshots](session-1/screenshots/) | `main` |
| **Session 2** | File Permissions, Process Commands & Shell Scripting | [session-2/](session-2/) | [DOCX](session-2/File_Permissions_Processes_Shell_Scripting_Report.docx) · [PDF](session-2/File_Permissions_Processes_Shell_Scripting_Report.pdf) · [Screenshots](session-2/screenshots/) | `main` |

## Quick Run — Session 1 (Linux File System Commands)

Log in to Ubuntu Linux via WSL and run the lab script:

```cmd
cd "C:\Users\ABHIRAM\Downloads\OS\session-1"
wsl -d Ubuntu bash linux_fs_lab.sh
```

Run automated verification tests:

```cmd
cd "C:\Users\ABHIRAM\Downloads\OS\session-1"
python -m unittest discover -v
```

### Session 1 Documentation & Screenshots
- **1(1) — File System Navigation:** [Linux_Commands_Lab_Report.docx](session-1/Linux_Commands_Lab_Report.docx) · [Linux_Commands_Lab_Report.pdf](session-1/Linux_Commands_Lab_Report.pdf) (`01`–`07`)
- **1(2) — Misc Commands, Redirection & Pipes:** [Misc_Commands_Redirection_Pipes_Report.docx](session-1/Misc_Commands_Redirection_Pipes_Report.docx) · [Misc_Commands_Redirection_Pipes_Report.pdf](session-1/Misc_Commands_Redirection_Pipes_Report.pdf) (`08`–`11`)
- [session-1/screenshots/](session-1/screenshots/) — Standalone Ubuntu terminal screenshots (`01`–`11`)

## Quick Run — Session 2 (File Permissions, Processes & Shell Scripting)

Run the Session 2 scripts in Ubuntu WSL and verify with automated tests:

```cmd
cd "C:\Users\ABHIRAM\Downloads\OS\session-2"
wsl -d Ubuntu bash permissions_lab.sh
wsl -d Ubuntu bash process_lab.sh
python -m unittest discover -v
```

### Session 2 Documentation & Screenshots
- [File_Permissions_Processes_Shell_Scripting_Report.docx](session-2/File_Permissions_Processes_Shell_Scripting_Report.docx) — Formatted Word lab report with embedded Ubuntu terminal screenshots
- [File_Permissions_Processes_Shell_Scripting_Report.pdf](session-2/File_Permissions_Processes_Shell_Scripting_Report.pdf) — Exported PDF lab report
- [session-2/screenshots/](session-2/screenshots/) — Standalone Ubuntu terminal screenshots (`01`–`06`)
