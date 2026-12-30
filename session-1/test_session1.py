"""Automated tests verifying the Session 1 Linux file-system lab script in WSL Ubuntu."""

from __future__ import annotations

from pathlib import Path
import subprocess
import unittest

SESSION_DIR = Path(__file__).resolve().parent
LAB_SCRIPT = SESSION_DIR / "linux_fs_lab.sh"
WORK_DIR = SESSION_DIR / "lab_workspace"


def _to_wsl_path(win_path: Path) -> str:
    drive = win_path.drive.rstrip(":").lower()
    rest = win_path.as_posix().split(":", 1)[-1]
    return f"/mnt/{drive}{rest}"


class TestLinuxFileSystemLab(unittest.TestCase):
    def test_lab_script_contains_all_14_commands(self) -> None:
        text = LAB_SCRIPT.read_text(encoding="utf-8")
        required = (
            "man",
            "pwd",
            "ls",
            "cd",
            "mkdir",
            "rmdir",
            "touch",
            "cp",
            "mv",
            "rm",
            "cat",
            "more",
            "head",
            "tail",
        )
        for cmd in required:
            self.assertRegex(text, rf"\b{cmd}\b", f"Missing command '{cmd}' in linux_fs_lab.sh")

    def test_run_lab_script_in_wsl_ubuntu(self) -> None:
        wsl_script = _to_wsl_path(LAB_SCRIPT)
        proc = subprocess.run(
            ["wsl", "-d", "Ubuntu", "bash", wsl_script],
            capture_output=True,
            text=True,
            timeout=90,
        )
        self.assertEqual(
            proc.returncode,
            0,
            f"WSL script failed (rc={proc.returncode}):\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}",
        )
        self.assertIn("All 14 Linux file-system commands completed successfully.", proc.stdout)
        self.assertIn("Line 01:", proc.stdout)
        self.assertIn("Line 16:", proc.stdout)
        self.assertTrue((WORK_DIR / "docs" / "notes.txt").is_file())
        self.assertTrue((WORK_DIR / "projects" / "week1" / "src" / "renamed.txt").is_file())
        self.assertFalse((WORK_DIR / "projects" / "week1" / "notes_backup.txt").exists())
        self.assertFalse((WORK_DIR / "temp_dir").exists())


if __name__ == "__main__":
    unittest.main()
