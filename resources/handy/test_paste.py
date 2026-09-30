#!/usr/bin/env python3
"""Run with python3 resources/handy/test_paste.py; never inject real input."""
import json
import os
import subprocess
import tempfile
from pathlib import Path

SCRIPT = Path(__file__).with_name("paste.sh")
MOCK = """#!/usr/bin/env python3
import json, os, sys
from pathlib import Path
name = Path(sys.argv[0]).name
with open(os.environ["CALLS"], "a") as log:
    log.write(json.dumps([name, sys.argv[1:], sys.stdin.read() if name == "wl-copy" else None]) + "\\n")
if name == "hyprctl":
    window = json.loads(os.environ["WINDOW"])
    count = Path(os.environ["COUNT"])
    n = int(count.read_text()) if count.exists() else 0
    count.write_text(str(n + 1))
    if n and os.environ.get("CHANGE_FOCUS"):
        window["address"] = "0xother"
    print(json.dumps(window))
elif name == "xdotool" and sys.argv[1] == "getwindowfocus":
    print("42")
elif name == "wl-copy" and os.environ.get("FAIL_COPY"):
    sys.exit(1)
"""


def check(window, expected, *, change_focus=False, fail_copy=False, args=None):
    with tempfile.TemporaryDirectory() as d:
        root = Path(d)
        mock = root / "mock"
        mock.write_text(MOCK)
        mock.chmod(0o755)
        for name in ["hyprctl", "wl-copy", "xdotool", "wtype"]:
            (root / name).symlink_to(mock)
        env = dict(
            os.environ,
            PATH=f"{root}:{os.environ['PATH']}",
            WINDOW=json.dumps(window),
            CALLS=str(root / "calls"),
            COUNT=str(root / "count"),
        )
        if change_focus:
            env["CHANGE_FOCUS"] = "1"
        if fail_copy:
            env["FAIL_COPY"] = "1"
        text = "-你好 'quoted' $HOME\nsecond line"
        result = subprocess.run(
            ["bash", str(SCRIPT), *(args if args is not None else [text])],
            env=env,
            capture_output=True,
            text=True,
        )
        calls = (
            [json.loads(line) for line in (root / "calls").read_text().splitlines()]
            if (root / "calls").exists()
            else []
        )
        injected = [
            (name, argv)
            for name, argv, _ in calls
            if name == "wtype" or (name == "xdotool" and argv[0] == "key")
        ]
        assert injected == expected, (result.stderr, injected, expected)
        assert (result.returncode == 0) == bool(expected), result.stderr
        for name, argv, payload in calls:
            if name == "wl-copy":
                assert argv == ["--type", "text/plain;charset=utf-8"]
                assert payload == text


if __name__ == "__main__":
    window = {"address": "0x123", "class": "wechat", "xwayland": True}
    check(window, [("xdotool", ["key", "--clearmodifiers", "ctrl+v"])])
    check(
        dict(window, **{"class": "XTerm"}),
        [("xdotool", ["key", "--clearmodifiers", "ctrl+shift+v"])],
    )
    check(
        dict(window, **{"class": "zen", "xwayland": False}),
        [("wtype", ["-M", "ctrl", "-k", "v", "-m", "ctrl"])],
    )
    check(
        dict(window, **{"class": "com.mitchellh.ghostty", "xwayland": False}),
        [
            (
                "wtype",
                ["-M", "ctrl", "-M", "shift", "-k", "v", "-m", "shift", "-m", "ctrl"],
            )
        ],
    )
    check(window, [], change_focus=True)
    check(window, [], fail_copy=True)
    check({}, [])
    check(window, [], args=[])
    print(
        "PASS: 8 routing/error cases; Unicode, multiline and shell metacharacters preserved."
    )
