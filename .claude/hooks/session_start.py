"""Claude Code runs this when a Claude session opens in this repo (the SessionStart hook in
.claude/settings.json). It gets the session ready to mod:

  1. runs `mpm ready --fetch`: asks GitHub what's new, then checks the tools, MO2, this repo,
     each mod against MO2, the kit, SKSE and DevBench. Changes none of your files. What it prints
     is what Claude reads first, so Claude knows the state before you say anything.
  2. opens the corner window (`pyw mpm.py corner`). If it's open already, it comes to the front.

The dev kit (mpm-devkit) lives outside this repo. Where it is on your PC goes in
.claude/settings.local.json, which isn't committed:
    {"env": {"MPM_KIT": "<the folder with mpm.py>"}}
A worktree (a second copy of the repo, as Claude's sessions make) has no settings.local.json of its own:
then the one in the main copy is read. Without any, this only says how to set it.
Python's standard library only.
"""
import json
import os
import subprocess
import sys

READY_SECONDS = 90


HERE = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))     # the repo's folder


def main_copy(repo):
    """The main copy of the repo when `repo` is a worktree, else None. A worktree's .git is a file:
    "gitdir: <main copy>/.git/worktrees/<name>"."""
    try:
        with open(os.path.join(repo, ".git"), encoding="utf-8") as f:
            line = f.read().strip()
    except OSError:
        return None     # no .git file: a folder (the main copy itself) or no repo at all
    if not line.startswith("gitdir:"):
        return None
    gitdir = os.path.normpath(os.path.join(repo, line[len("gitdir:"):].strip()))
    parts = gitdir.replace("\\", "/").split("/")
    if len(parts) < 3 or parts[-2] != "worktrees" or parts[-3] != ".git":
        return None
    return os.path.dirname(os.path.dirname(os.path.dirname(gitdir)))


def settings_kit(repo):
    """MPM_KIT from the repo's .claude/settings.local.json, or from the main copy's for a worktree."""
    for folder in (repo, main_copy(repo)):
        if not folder:
            continue
        try:
            with open(os.path.join(folder, ".claude", "settings.local.json"), encoding="utf-8") as f:
                found = (json.load(f).get("env") or {}).get("MPM_KIT", "")
        except (OSError, ValueError, AttributeError):
            continue
        if found:
            return found
    return ""


def kit_dir(env=None, repo=HERE):
    """The kit's folder (with mpm.py), or None."""
    env = os.environ if env is None else env
    folder = env.get("MPM_KIT", "") or settings_kit(repo)
    return folder if folder and os.path.isfile(os.path.join(folder, "mpm.py")) else None


def no_window():
    return getattr(subprocess, "CREATE_NO_WINDOW", 0)


def ready(kit, run=subprocess.run):
    """mpm ready --fetch's report, as text."""
    try:
        done = run([sys.executable, os.path.join(kit, "mpm.py"), "ready", "--fetch"], cwd=kit,
                   capture_output=True, text=True, encoding="utf-8", errors="replace",
                   timeout=READY_SECONDS, creationflags=no_window())
    except subprocess.TimeoutExpired:
        return f"mpm ready didn't finish in {READY_SECONDS} s; run it by hand: py mpm.py ready"
    return (done.stdout or "") + (done.stderr or "")


def pythonw():
    """pythonw.exe beside this Python (a window and no console), else this Python."""
    candidate = os.path.join(os.path.dirname(sys.executable), "pythonw.exe")
    return candidate if os.path.isfile(candidate) else sys.executable


def open_corner(kit, popen=subprocess.Popen):
    """Start the corner window on its own, so this hook ends while the window stays."""
    flags = no_window() | getattr(subprocess, "DETACHED_PROCESS", 0) | getattr(subprocess, "CREATE_NEW_PROCESS_GROUP", 0)
    popen([pythonw(), os.path.join(kit, "mpm.py"), "corner"], cwd=kit, creationflags=flags,
          stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, close_fds=True)


def main(env=None, run=subprocess.run, popen=subprocess.Popen, repo=HERE) -> str:
    kit = kit_dir(env, repo)
    if kit is None:
        return ("Moth Priest session start: the dev kit wasn't found. Put its folder in "
                ".claude/settings.local.json as {\"env\": {\"MPM_KIT\": \"<the folder with mpm.py>\"}}, "
                "then start a new session.")
    report = ready(kit, run)
    try:
        open_corner(kit, popen)
        corner = "The corner window is open (top left)."
    except OSError as e:
        corner = f"The corner window didn't open: {e}"
    return f"Moth Priest session start: py mpm.py ready --fetch said:\n\n{report.rstrip()}\n\n{corner}"


if __name__ == "__main__":
    print(main())
