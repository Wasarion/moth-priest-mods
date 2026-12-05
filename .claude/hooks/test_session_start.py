"""Tests for session_start.py. Run them from the repo's folder:
    py -m unittest discover -s .claude/hooks
"""
import os
import subprocess
import sys
import tempfile
import unittest

sys.path.insert(0, os.path.dirname(__file__))
import session_start  # noqa: E402


def a_kit():
    folder = tempfile.mkdtemp(prefix="mpm-kit-")
    with open(os.path.join(folder, "mpm.py"), "w", encoding="utf-8") as f:
        f.write("# the kit\n")
    return folder


class SessionStart(unittest.TestCase):
    def test_no_kit_says_how_to_set_it(self):
        text = session_start.main(env={}, run=self.fail, popen=self.fail)
        self.assertIn("MPM_KIT", text)
        self.assertIn("settings.local.json", text)

    def test_a_kit_folder_without_mpm_py(self):
        self.assertIsNone(session_start.kit_dir({"MPM_KIT": tempfile.mkdtemp()}))

    def test_ready_then_the_corner_window(self):
        kit = a_kit()
        ran, opened = [], []

        def run(cmd, **kw):
            ran.append(cmd)
            return subprocess.CompletedProcess(cmd, 0, "Tools\n  ok    Game folder\n\nReady to mod.\n", "")

        text = session_start.main(env={"MPM_KIT": kit}, run=run, popen=lambda cmd, **kw: opened.append((cmd, kw)))
        self.assertEqual(ran[0][1:], [os.path.join(kit, "mpm.py"), "ready", "--fetch"])
        self.assertIn("Ready to mod.", text)
        self.assertEqual(opened[0][0][1:], [os.path.join(kit, "mpm.py"), "corner"])
        self.assertEqual(opened[0][1]["stdout"], subprocess.DEVNULL)     # the hook doesn't wait on the window
        self.assertIn("corner window is open", text)

    def test_ready_too_slow(self):
        def run(cmd, **kw):
            raise subprocess.TimeoutExpired(cmd, 90)
        text = session_start.main(env={"MPM_KIT": a_kit()}, run=run, popen=lambda cmd, **kw: None)
        self.assertIn("didn't finish", text)


if __name__ == "__main__":
    unittest.main()
