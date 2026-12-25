"""Path resolution helpers supporting source, portable, and installed Aura builds."""

import os
import sys
import tempfile


def get_bundle_dir() -> str:
    """Return the read-only directory containing bundled application assets."""
    if getattr(sys, "frozen", False):
        return sys._MEIPASS
    return os.path.dirname(os.path.abspath(__file__))


def get_exe_dir() -> str:
    """Return the directory containing the running executable (or source root)."""
    if getattr(sys, "frozen", False):
        return os.path.dirname(sys.executable)
    return os.path.dirname(os.path.abspath(__file__))


def _is_dir_writable(path: str) -> bool:
    """Return True if the current process can create and remove files in path."""
    if not path or not os.path.isdir(path):
        return False
    try:
        fd, probe_path = tempfile.mkstemp(prefix=".aura_write_test_", dir=path)
        os.close(fd)
        os.remove(probe_path)
        return True
    except OSError:
        return False


def get_data_dir() -> str:
    """Return the persistent writable directory for .env, go2rtc, and logs."""
    exe_dir = get_exe_dir()

    if not getattr(sys, "frozen", False):
        return exe_dir

    # Preserve existing portable configurations when placed next to a writable Aura.exe.
    if os.path.exists(os.path.join(exe_dir, ".env")) and _is_dir_writable(exe_dir):
        return exe_dir

    # Installed builds (marked by .installed) or read-only folders (e.g., Program Files)
    # store mutable user data in %APPDATA%\Aura.
    if os.path.exists(os.path.join(exe_dir, ".installed")) or not _is_dir_writable(exe_dir):
        appdata = os.environ.get("APPDATA")
        if appdata:
            data_dir = os.path.join(appdata, "Aura")
        else:
            data_dir = os.path.join(os.path.expanduser("~"), ".config", "Aura")
        os.makedirs(data_dir, exist_ok=True)
        return data_dir

    return exe_dir


def get_icon_path():
    """Return the path to aura.ico from bundle or executable directory, if present."""
    for base in (get_bundle_dir(), get_exe_dir()):
        candidate = os.path.join(base, "aura.ico")
        if os.path.exists(candidate):
            return candidate
    return None
