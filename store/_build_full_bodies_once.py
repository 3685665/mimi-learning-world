"""Build listing_full_bodies.json with all Play language keys (one-shot)."""

from __future__ import annotations

import json
import re
import sys
import time
from pathlib import Path

from sync_autism_listings import (
    TRANSLATE_TARGET,
    _english_full_template,
    _parse_tr_full,
)

OUT = Path(__file__).parent / "listing_full_bodies.json"
PRIVACY = "https://mimi-kids-legal.web.app/privacy/"
TERMS = "https://mimi-kids-legal.web.app/terms/"

REQUIRED_KEYS = [
    "en", "de", "fr", "es", "pt", "pt-PT", "it", "nl", "pl", "ru", "uk", "ar", "hi", "bn", "ur",
    "zh-CN", "zh-TW", "ja", "ko", "vi", "th", "id", "ms", "cs", "da", "sv", "no", "fi", "el", "he",
    "hu", "ro", "fa", "sk", "sl", "hr", "bg", "sr", "mk", "lt", "lv", "et", "ca", "gl", "eu", "af",
    "sq", "az", "be", "hy", "ka", "kk", "ky", "km", "lo", "mn", "my", "ne", "si", "kn", "gu", "pa",
    "mr", "ml", "ta", "te", "am", "sw", "zu", "fil", "rm", "is", "tr",
]

EN_MARKER = "A calm learning app designed for autistic children"


def english_footer() -> str:
    return f"\n\nPrivacy policy: {PRIVACY}\nTerms of use: {TERMS}"


def fit_play_limit(text: str, limit: int = 4000) -> str:
    if len(text) <= limit:
        return text
    text = text.replace(" — ", "-").replace(" – ", "-").replace("  ", " ")
    if len(text) <= limit:
        return text
    if "Privacy policy:" in text or "Gizlilik politikası:" in text:
        for sep in ("\n\nPrivacy policy:", "\n\nGizlilik politikası:"):
            if sep in text:
                main, footer = text.rsplit(sep, 1)
                footer = sep + footer
                break
        else:
            main, footer = text, ""
    else:
        main, footer = text, ""

    lines = main.split("\n")

    def protected(line: str) -> bool:
        u = line.upper()
        keys = (
            "LANGUAGE",
            "LÍNGUA",
            "IDIOMA",
            "LANGUE",
            "LINGUA",
            "TAAL",
            "JĘZYK",
            "ЯЗЫК",
            "МОВ",
            "SPRACH",
            "DİL",
            " DIL",
            "اللغ",
            "भाष",
            "ভাষ",
            "زبان",
            "语言",
            "語言",
            "言語",
            "언어",
            "NGÔN",
            "ภาษ",
            "BAHASA",
            "PRICING",
            "ÜCRET",
            "PREIS",
            "PRIX",
            "PREÇO",
            "PREZZO",
            "PRIJS",
            "CENA",
            "ЦЕН",
            "ВАРТ",
            "GIÁ",
            "ราคา",
            "HARGA",
            "IMPORTANT",
            "ÖNEMLİ",
            "WICHTIG",
            "EMOTIONAL",
            "DUYGUSAL",
            "SOCIAL SUPPORT",
            "PARENT",
            "EBEVEYN",
            "BETREUER",
            "CAREGIVER",
        )
        return any(k in u for k in keys)

    while len("\n".join(lines) + footer) > limit:
        removed = False
        for i in range(len(lines) - 1, -1, -1):
            line = lines[i]
            if protected(line) or not line.strip():
                continue
            # game mode lines (dash, not numbered world)
            if "-" in line and not re.match(r"^\d+\.", line.strip()):
                lines.pop(i)
                removed = True
                break
        if not removed:
            for i in range(len(lines) - 1, -1, -1):
                line = lines[i].strip()
                if protected(lines[i]) or not line:
                    continue
                if re.match(r"^\d+\.", line):
                    lines.pop(i)
                    removed = True
                    break
        if not removed:
            break
    return "\n".join(lines) + footer


BING_LANG: dict[str, str] = {
    "zh-CN": "zh-Hans",
    "zh-TW": "zh-Hant",
    "pt-PT": "pt-PT",
    "pt": "pt",
    "he": "he",
    "fil": "fil",
    "no": "nb",
    "sr": "sr-Latn",
    "rm": "de",  # Romansh not on Bing; closest store locale copy
}


def _translate_chunk(chunk: str, tgt: str) -> str:
    import translators as ts

    last_err: Exception | None = None
    for attempt in range(6):
        try:
            out = ts.translate_text(
                chunk,
                translator="bing",
                from_language="en",
                to_language=tgt,
            )
            if not out or not str(out).strip():
                raise ValueError("empty translation")
            return str(out)
        except Exception as e:
            last_err = e
            msg = str(e)
            if "Unsupported to_language" in msg and attempt == 0:
                from deep_translator import GoogleTranslator

                try:
                    g_tgt = tgt.replace("zh-Hans", "zh-CN").replace("zh-Hant", "zh-TW")
                    g_tgt = g_tgt.replace("nb", "no")
                    return GoogleTranslator(source="en", target=g_tgt).translate(chunk)
                except Exception as ge:
                    last_err = ge
            time.sleep(4 * (attempt + 1))
    raise RuntimeError(f"chunk translate failed ({tgt})") from last_err


def translate_one(text: str, lang: str) -> str:
    tgt = BING_LANG.get(lang, TRANSLATE_TARGET.get(lang, lang))
    if tgt == "iw":
        tgt = "he"
    parts = [p.strip() for p in text.split("\n\n") if p.strip()]
    out_parts: list[str] = []
    for part in parts:
        if len(part) > 1200:
            lines = part.split("\n")
            buf: list[str] = []
            cur = ""
            for line in lines:
                candidate = f"{cur}\n{line}".strip() if cur else line
                if len(candidate) > 1000 and cur:
                    out_parts.append(_translate_chunk(cur, tgt))
                    cur = line
                    time.sleep(0.8)
                else:
                    cur = candidate
            if cur:
                out_parts.append(_translate_chunk(cur, tgt))
        else:
            out_parts.append(_translate_chunk(part, tgt))
        time.sleep(0.8)
    return "\n\n".join(out_parts)


def needs_translate(val: str) -> bool:
    if not val.strip():
        return True
    return val.startswith(EN_MARKER)


def eu_pt_tweak(pt_text: str) -> str:
    """Light European Portuguese phrasing on top of pt-BR machine translation."""
    repl = {
        "baixar": "transferir",
        "Baixar": "Transferir",
        "você": "si",
        "Você": "Si",
        "criança escolhe": "a criança escolhe",
        "sem anúncios surpresa": "sem anúncios inesperados",
    }
    out = pt_text
    for a, b in repl.items():
        out = out.replace(a, b)
    return out


def main() -> int:
    en_full = _english_full_template()
    tr_full = _parse_tr_full()
    body_en = en_full.rsplit("Privacy policy:", 1)[0].strip()

    data: dict[str, str] = {}
    if OUT.is_file():
        data = json.loads(OUT.read_text(encoding="utf-8"))

    data["en"] = en_full
    data["tr"] = tr_full

    for lang in REQUIRED_KEYS:
        if lang in ("en", "tr"):
            continue
        if lang in data and not needs_translate(data[lang]):
            print(f"skip {lang} (ok)", flush=True)
            continue
        print(f"translate {lang}...", flush=True)
        translated = translate_one(body_en, lang)
        if lang == "pt-PT":
            translated = eu_pt_tweak(translated)

        data[lang] = fit_play_limit(translated.rstrip() + english_footer())
        OUT.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
        time.sleep(2)

    # Ensure exact key set
    final = {k: data[k] for k in REQUIRED_KEYS if k in data}
    missing = [k for k in REQUIRED_KEYS if k not in final]
    if missing:
        print("MISSING KEYS:", missing, file=sys.stderr)
        return 1

    for k in list(final.keys()):
        final[k] = fit_play_limit(final[k])

    OUT.write_text(json.dumps(final, ensure_ascii=False, indent=2), encoding="utf-8")

    over = {k: len(v) for k, v in final.items() if len(v) > 4000}
    print(f"Wrote {len(final)} bodies -> {OUT}")
    if over:
        print("OVER 4000:", over)
    else:
        print("All under 4000 chars")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())