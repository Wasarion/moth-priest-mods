"""Claude Code runs this when a Claude session opens in this repo (the SessionStart hook in
.claude/settings.json). It gets the session ready to mod:

  1. runs `mpm ready --fetch`: asks GitHub what's new, then checks the tools, MO2, this repo,
     each mod against MO2, the kit, SKSE and DevBench. Changes none of your files. What it prints
     is what Claude reads first, so Claude knows the state before you say anything.
  2. opens the corner window (`pyw mpm.py corner`). If it's open already, it comes to the front.

The dev kit (mpm-devkit) lives outside this repo. Where it is on your PC goes in
.claude/settings.local.json, which isn't committed:
    {"env": {"MPM_KIT": "<the folder with mpm.py>"}}
Without it, this only says how to set it. Python's standard library only.
"""
import os
import subprocess
import sys

READY_SECONDS = 90


def kit_dir(env=None):
    """The kit's folder (with mpm.py), or None."""
    env = os.environ if env is None else env
    folder = env.get("MPM_KIT", "")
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


def main(env=None, run=subprocess.run, popen=subprocess.Popen) -> str:
    kit = kit_dir(env)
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
