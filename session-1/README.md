# Session 1 — Linux File System Navigation & File/Directory Operations

Logs into an **Ubuntu Linux** environment (via **WSL 2**) and demonstrates essential Linux commands for manual lookup, directory navigation, creating/copying/moving/deleting files and directories, and inspecting file contents:

`man`, `pwd`, `ls`, `cd`, `mkdir`, `rmdir`, `touch`, `cp`, `mv`, `rm`, `cat`, `more`, `head`, `tail`

## Command Reference

| Command | Purpose | Example |
| --- | --- | --- |
| `man` | View manual page for a command | `man ls` (press `q` to quit) |
| `pwd` | Print current working directory | `pwd` |
| `ls` | List directory contents | `ls -la` |
| `cd` | Change current directory | `cd projects/week1` |
| `mkdir` | Create directories (`-p` for nested) | `mkdir -p projects/week1/src` |
| `rmdir` | Remove empty directory | `rmdir temp_dir` |
| `touch` | Create empty file or update timestamp | `touch docs/empty.txt` |
| `cp` | Copy files or directories (`-r`) | `cp docs/notes.txt projects/notes_backup.txt` |
| `mv` | Move or rename files/directories | `mv docs/empty.txt projects/week1/src/renamed.txt` |
| `rm` | Delete files or directories (`-r`) | `rm projects/notes_backup.txt` |
| `cat` | Display full file contents | `cat -n docs/notes.txt` |
| `more` | View file contents one page at a time | `more docs/notes.txt` |
| `head` | Display first *N* lines of a file | `head -n 3 docs/notes.txt` |
| `tail` | Display last *N* lines of a file | `tail -n 3 docs/notes.txt` |

## Project Structure

```text
.
├── linux_fs_lab.sh               # Automated Bash lab script exercising all 14 Linux commands
├── sample_notes.txt              # 16-line sample text file used for cat, more, head, tail, cp, mv, rm
├── test_session1.py              # Automated unittest suite running the script in WSL Ubuntu
├── Linux_Commands_Lab_Report.docx # Session 1 lab report (Word) with embedded screenshots
├── Linux_Commands_Lab_Report.pdf  # Session 1 lab report (PDF)
├── screenshots/                  # 7 Ubuntu terminal screenshots (01–07)
└── README.md
```

## Documentation

- [Linux_Commands_Lab_Report.docx](Linux_Commands_Lab_Report.docx)
- [Linux_Commands_Lab_Report.pdf](Linux_Commands_Lab_Report.pdf)

## Getting Started (Command Prompt + WSL Ubuntu)

### Option A: Log into Ubuntu Linux and run interactively

```cmd
wsl -d Ubuntu
```
Once inside the Ubuntu Linux prompt (`$`), navigate to the folder and run commands step by step:

```bash
cd /mnt/c/Users/ABHIRAM/Downloads/OS/session-1
pwd
ls -la
man ls
mkdir -p demo_dir/sub_dir
cd demo_dir
pwd
touch notes.txt
cp ../sample_notes.txt notes.txt
cat notes.txt
more notes.txt
head -n 4 notes.txt
tail -n 4 notes.txt
mv notes.txt sub_dir/renamed_notes.txt
ls -R
rm sub_dir/renamed_notes.txt
rmdir sub_dir
cd ..
rmdir demo_dir
```

### Option B: Run the automated Bash script & tests

From Command Prompt (`cmd`):

```cmd
cd "C:\Users\ABHIRAM\Downloads\OS\session-1"
wsl -d Ubuntu bash linux_fs_lab.sh
python -m unittest discover -v
```

## Terminal Screenshots

1. **Login & Manual Pages (`whoami`, `hostname`, `lsb_release`, `man`)**

   ![Login and man ls](screenshots/01_login_and_man.png)

2. **Working Directory & Listing (`pwd`, `ls -la`)**

   ![pwd and ls -la](screenshots/02_pwd_and_ls.png)

3. **Create, Navigate & Remove Empty Directories (`mkdir`, `cd`, `rmdir`)**

   ![mkdir, cd, and rmdir](screenshots/03_mkdir_cd_rmdir.png)

4. **Create Empty Files & Display Contents (`touch`, `cat`)**

   ![touch and cat](screenshots/04_touch_and_cat.png)

5. **Paging & Inspecting File Slices (`more`, `head`, `tail`)**

   ![more, head, and tail](screenshots/05_more_head_tail.png)

6. **Copy, Rename & Move Files (`cp`, `mv`)**

   ![cp and mv](screenshots/06_cp_and_mv.png)

7. **Delete Files & Recursive Cleanup (`rm`, `rm -rv`)**

   ![rm and cleanup](screenshots/07_rm_and_cleanup.png)
