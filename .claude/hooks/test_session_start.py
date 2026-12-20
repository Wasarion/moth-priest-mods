"""Tests for session_start.py. Run them from the repo's folder:
    py -m unittest discover -s .claude/hooks
"""
import json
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


def a_repo(kit=None):
    """A main copy of the repo, with MPM_KIT in its settings.local.json when kit is given."""
    repo = tempfile.mkdtemp(prefix="mpm-mods-")
    os.makedirs(os.path.join(repo, ".git", "worktrees", "part-e"))
    os.makedirs(os.path.join(repo, ".claude"))
    if kit:
        with open(os.path.join(repo, ".claude", "settings.local.json"), "w", encoding="utf-8") as f:
            json.dump({"env": {"MPM_KIT": kit}}, f)
    return repo


def a_worktree(main):
    """A worktree of `main`, as git makes one: its .git is a file that names the main copy's .git/worktrees/<name>."""
    tree = tempfile.mkdtemp(prefix="mpm-mods-part-e-")
    with open(os.path.join(tree, ".git"), "w", encoding="utf-8") as f:
        f.write(f"gitdir: {os.path.join(main, '.git', 'worktrees', 'part-e')}\n")
    return tree


class SessionStart(unittest.TestCase):
    def test_no_kit_says_how_to_set_it(self):
        text = session_start.main(env={}, run=self.fail, popen=self.fail, repo=a_repo())
        self.assertIn("MPM_KIT", text)
        self.assertIn("settings.local.json", text)

    def test_a_kit_folder_without_mpm_py(self):
        self.assertIsNone(session_start.kit_dir({"MPM_KIT": tempfile.mkdtemp()}, a_repo()))

    def test_a_worktree_finds_the_kit_in_the_main_copys_settings(self):
        kit = a_kit()
        main = a_repo(kit)
        self.assertEqual(session_start.kit_dir({}, a_worktree(main)), kit)
        self.assertEqual(session_start.kit_dir({}, main), kit)

    def test_the_worktrees_own_setting_comes_first(self):
        own, other = a_kit(), a_kit()
        tree = a_worktree(a_repo(other))
        os.makedirs(os.path.join(tree, ".claude"))
        with open(os.path.join(tree, ".claude", "settings.local.json"), "w", encoding="utf-8") as f:
            json.dump({"env": {"MPM_KIT": own}}, f)
        self.assertEqual(session_start.kit_dir({}, tree), own)

    def test_a_worktree_without_any_setting_says_how_to_set_it(self):
        text = session_start.main(env={}, run=self.fail, popen=self.fail, repo=a_worktree(a_repo()))
        self.assertIn("MPM_KIT", text)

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
