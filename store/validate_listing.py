"""Check Play short title (30) and short description (80) lengths in listing.md blocks."""

from __future__ import annotations

import re
import sys
from pathlib import Path

path = Path(__file__).parent / "listing.md"
text = path.read_text(encoding="utf-8")

title_re = re.compile(r"^`([^`]+)`\s*·\s*\*\*(\d+)/30", re.M)
short_re = re.compile(r"^`([^`]+)`\s*·\s*\*\*(\d+)/80", re.M)

errs = []
for m in title_re.finditer(text):
    s, claimed = m.group(1), int(m.group(2))
    actual = len(s)
    if actual > 30:
        errs.append(f"TITLE OVER {actual}/30: {s!r}")
    elif actual != claimed:
        errs.append(f"TITLE miscount {actual} vs {claimed}: {s!r}")

for m in short_re.finditer(text):
    s, claimed = m.group(1), int(m.group(2))
    actual = len(s)
    if actual > 80:
        errs.append(f"SHORT OVER {actual}/80: {s!r}")
    elif actual != claimed:
        errs.append(f"SHORT miscount {actual} vs {claimed}: {s!r}")

if errs:
    print("\n".join(errs))
    sys.exit(1)
print("listing.md: all tagged title/short lengths OK")
