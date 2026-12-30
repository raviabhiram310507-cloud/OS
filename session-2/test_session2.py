"""Automated tests verifying Session 2 scripts in WSL Ubuntu."""

from __future__ import annotations

from pathlib import Path
import shutil
import subprocess
import unittest

SESSION_DIR = Path(__file__).resolve().parent
PERM_SCRIPT = SESSION_DIR / "permissions_lab.sh"
PROC_SCRIPT = SESSION_DIR / "process_lab.sh"
FM_SCRIPT = SESSION_DIR / "file_management.sh"
WORK_DIR = SESSION_DIR / "s2_workspace"


def _to_wsl_path(win_path: Path) -> str:
    drive = win_path.drive.rstrip(":").lower()
    rest = win_path.as_posix().split(":", 1)[-1]
    return f"/mnt/{drive}{rest}"


class TestSession2PermissionsProcessesScripting(unittest.TestCase):
    def tearDown(self) -> None:
        if WORK_DIR.exists():
            shutil.rmtree(WORK_DIR, ignore_errors=True)

    def test_scripts_contain_required_commands(self) -> None:
        perm = PERM_SCRIPT.read_text(encoding="utf-8")
        for cmd in ("ls", "chmod", "chown", "umask"):
            self.assertRegex(perm, rf"\b{cmd}\b", f"Missing '{cmd}' in permissions_lab.sh")

        proc = PROC_SCRIPT.read_text(encoding="utf-8")
        for cmd in ("ps", "top", "kill", "jobs", "bg", "fg"):
            self.assertRegex(proc, rf"\b{cmd}\b", f"Missing '{cmd}' in process_lab.sh")

        fm = FM_SCRIPT.read_text(encoding="utf-8")
        for kw in ("if", "for", "cp", "mkdir"):
            self.assertRegex(fm, rf"\b{kw}\b", f"Missing '{kw}' in file_management.sh")

    def test_permissions_lab_in_wsl(self) -> None:
        res = subprocess.run(
            ["wsl", "-d", "Ubuntu", "bash", _to_wsl_path(PERM_SCRIPT)],
            stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=90,
        )
        self.assertEqual(res.returncode, 0, f"STDOUT:\n{res.stdout}\nSTDERR:\n{res.stderr}")
        self.assertIn("-rwxr-xr--", res.stdout)
        self.assertIn("Permission denied", res.stdout)
        self.assertIn("drwxr-xr-x", res.stdout)
        self.assertIn("drwx------", res.stdout)

    def test_process_lab_in_wsl(self) -> None:
        res = subprocess.run(
            ["wsl", "-d", "Ubuntu", "bash", _to_wsl_path(PROC_SCRIPT)],
            stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=90,
        )
        self.assertEqual(res.returncode, 0, f"STDOUT:\n{res.stdout}\nSTDERR:\n{res.stderr}")
        self.assertIn("PID", res.stdout)
        self.assertIn("Tasks:", res.stdout)
        self.assertIn("Stopped", res.stdout)
        self.assertIn("Terminated PID=", res.stdout)

    def test_file_management_script_in_wsl(self) -> None:
        src = WORK_DIR / "Source"
        bak = WORK_DIR / "Backup"
        src.mkdir(parents=True, exist_ok=True)
        for name in ("file1.txt", "file2.txt", "file3.txt", "file4.csv"):
            (src / name).write_text(f"data {name}\n", encoding="utf-8")

        res = subprocess.run(
            ["wsl", "-d", "Ubuntu", "bash", _to_wsl_path(FM_SCRIPT), _to_wsl_path(src), _to_wsl_path(bak)],
            stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=90,
        )
        self.assertEqual(res.returncode, 0, f"STDOUT:\n{res.stdout}\nSTDERR:\n{res.stderr}")
        self.assertIn("Backup directory created", res.stdout)
        self.assertIn("Total files copied: 3", res.stdout)
        for txt in ("file1.txt", "file2.txt", "file3.txt"):
            self.assertTrue((bak / txt).is_file())
        self.assertFalse((bak / "file4.csv").exists())


if __name__ == "__main__":
    unittest.main()
