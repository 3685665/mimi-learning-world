"""Validate title (30) and short (80) in store/listings/*.md."""

from __future__ import annotations

import re
import sys
from pathlib import Path

LISTINGS = Path(__file__).parent / "listings"

errs: list[str] = []
for path in sorted(LISTINGS.glob("*.md")):
    text = path.read_text(encoding="utf-8")
    title_m = re.search(r"## Title.*\n(.+)", text)
    short_m = re.search(r"## Short description.*\n(.+)", text)
    if not title_m or not short_m:
        errs.append(f"{path.name}: missing title/short")
        continue
    title, short = title_m.group(1).strip(), short_m.group(1).strip()
    if len(title) > 30:
        errs.append(f"TITLE {len(title)}/30 {path.name}: {title!r}")
    if len(short) > 80:
        errs.append(f"SHORT {len(short)}/80 {path.name}: {short!r}")

if errs:
    print("\n".join(errs))
    sys.exit(1)
print(f"OK: {len(list(LISTINGS.glob('*.md')))} listings")