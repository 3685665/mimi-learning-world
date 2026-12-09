"""One-shot: translate English full listing into each language (slow, Play-safe copy)."""

from __future__ import annotations

import json
import sys
import time
from pathlib import Path

from sync_autism_listings import (
    LOCALE_LANG,
    TRANSLATE_TARGET,
    _english_full_template,
)

OUT = Path(__file__).parent / "listing_full_bodies.json"
PRIVACY = "https://mimi-kids-legal.web.app/privacy/"
TERMS = "https://mimi-kids-legal.web.app/terms/"

# Unique langs (exclude tr — use tr-TR.md; en from template)
LANGS = sorted({v for v in LOCALE_LANG.values() if v not in ("tr", "en")})


def translate_one(text: str, lang: str) -> str:
    from deep_translator import GoogleTranslator

    tgt = TRANSLATE_TARGET.get(lang, lang)
    for attempt in range(5):
        try:
            return GoogleTranslator(source="en", target=tgt).translate(text)
        except Exception as e:
            wait = 8 * (attempt + 1)
            print(f"  retry {lang} in {wait}s ({e})", file=sys.stderr)
            time.sleep(wait)
    raise RuntimeError(f"translate failed: {lang}")


def main() -> int:
    en = _english_full_template()
    footer = (
        f"\n\nPrivacy policy: {PRIVACY}\n"
        f"Terms of use: {TERMS}"
    )
    body_en = en.rsplit("Privacy policy:", 1)[0].strip()
    existing: dict[str, str] = {}
    if OUT.is_file():
        existing = json.loads(OUT.read_text(encoding="utf-8"))
    data = dict(existing)
    data["en"] = en
    for lang in LANGS:
        cached = data.get(lang, "")
        if cached and not cached.startswith("A calm learning app"):
            print(f"skip {lang} (cached)")
            continue
        print(f"translate {lang}...")
        translated = translate_one(body_en, lang)
        data[lang] = (
            translated.rstrip()
            + "\n\nPrivacy policy: "
            + PRIVACY
            + "\nTerms of use: "
            + TERMS
        )
        time.sleep(4)
    OUT.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Wrote {len(data)} bodies -> {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())