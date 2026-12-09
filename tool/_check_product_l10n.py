import json
import re
from pathlib import Path

root = Path(__file__).resolve().parents[1]
visuals = json.loads((root / "assets/data/mimi_visuals.json").read_text(encoding="utf-8"))
world_copy = (root / "lib/features/world/l10n/world_copy.dart").read_text(encoding="utf-8")
lex = (root / "lib/features/clothes_catalog/data/clothes_lexicon.dart").read_text(encoding="utf-8")


def keys_from_dart(text: str, map_name: str) -> set[str]:
    m = re.search(rf"static const {map_name} = \{{\n(.*?)\n  \}};", text, re.S)
    if not m:
        return set()
    return set(re.findall(r"'([^']+)':", m.group(1)))


products_en = keys_from_dart(world_copy, "_productsEn")
clothes_en = keys_from_dart(lex, "productsEn")

all_ids: list[str] = []
by_cat: dict[str, list[str]] = {}
for cat, prods in visuals.get("categoryProducts", {}).items():
    ids = [p["id"] for p in prods]
    by_cat[cat] = ids
    all_ids.extend(ids)

missing: list[str] = []
for pid in sorted(set(all_ids)):
    if pid not in products_en and pid not in clothes_en:
        missing.append(pid)

print(f"Total products: {len(set(all_ids))}")
print(f"Missing translations: {len(missing)}")
for cat in sorted(by_cat):
    cat_missing = [i for i in by_cat[cat] if i in missing]
    if cat_missing:
        print(f"  {cat}: {len(cat_missing)} — sample: {cat_missing[:8]}")