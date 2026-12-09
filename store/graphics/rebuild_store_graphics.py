"""Regenerate Play Store PNGs from promo-art."""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


def run(script: str) -> None:
    cmd = [sys.executable, str(HERE / script)]
    print("+", " ".join(cmd))
    subprocess.check_call(cmd, cwd=ROOT)


def main() -> None:
    run("make_icon.py")
    run("make_screenshots.py")
    run("make_feature_graphic.py")
    print("\nUpload: icon-512.png, feature-1024x500.png, screenshots/phone-*.png")


if __name__ == "__main__":
    main()