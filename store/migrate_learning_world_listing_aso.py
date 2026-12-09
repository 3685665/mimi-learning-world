"""Retarget store/listing.md + store/listings/*.md for Mimi Learning World ASO."""

from __future__ import annotations

import re
import sys
from pathlib import Path

STORE = Path(__file__).parent
LISTING = STORE / "listing.md"
LISTINGS_DIR = STORE / "listings"

APP_NAME = "Mimi Learning World"

WORLDS_EN = (
    "**15 LEARNING WORLDS**\n"
    "Animals · Food · Daily routines · Clothes · Colors & shapes · Vehicles · "
    "Emotions · Home · Social skills · ABC · Numbers · Body · Weather · "
    "Professions · Shopping."
)

WORLDS_TR = (
    "**15 ÖĞRENME DÜNYASI**\n"
    "Hayvanlar · Yemek · Günlük rutinler · Kıyafetler · Renkler ve şekiller · "
    "Araçlar · Duygular · Ev · Sosyal beceriler · ABC · Sayılar · Vücut · "
    "Hava · Meslekler · Alışveriş."
)

EN_FULL = f"""**{APP_NAME}** is a calm, **sensory-friendly** learning app for **toddlers and preschoolers**, including children with **diverse learning needs**. With bunny **Mimi**, explore **15 learning worlds** — from animals and ABC to emotions, routines, and social skills — through big watercolor pictures and **14 gentle games** in each world. **No ads**, **no account**, **works offline** after download.

**14 HUB GAMES (every world)**
• **Explore** · **Listen** · **Match** · **Color** · **Puzzle**
• **Find it** · **Memory** · **Colors** · **Count** · **Big & Small**
• **Word List** · **Picture Word** · **Group Photo** · **Word Sticker**

{WORLDS_EN}

**CALM BY DESIGN** — no timers, no punishment for wrong answers, caregiver sensory settings.

**11 LANGUAGES** — spoken words & labels.

**FREE TO EXPLORE** — all **15 worlds** open to play; parent gate; optional premium where available.

Educational play only—not a medical or therapy app.

Privacy: https://mimi-kids-legal.web.app/privacy/
Terms: https://mimi-kids-legal.web.app/terms/"""

TR_FULL = f"""**{APP_NAME}**, **küçük çocuklar ve okul öncesi** için sakin, **duyusal dostu** bir **öğrenme** uygulamasıdır; **farklı öğrenme ihtiyaçları** olan çocuklar için de uygundur. **Mimi** ile **15 öğrenme dünyasında** — hayvanlardan ABC'ye, duygulardan rutinlere — büyük suluboya görseller ve her dünyada **14 oyun** ile keşfedin. **Reklam yok**, **hesap yok**, indirdikten sonra **çevrimdışı**.

**14 OYUN (her dünya)**
Keşfet · Dinle · Eşleştir · Boya · Yapboz · Bul · Hafıza · Renkler · Say · Büyük-küçük · Kelime listesi · Resim-kelime · Grup fotoğrafı · Çıkartma

{WORLDS_TR}

**SAKİN TASARIM** — süre yok, yanlış cevap cezası yok, ebeveyn duyusal ayarları.

**11 DİL** — sesli kelimeler ve etiketler.

**ÜCRETSİZ KEŞİF** — **15 dünyanın** tamamı açık; ebeveyn kilidi; isteğe bağlı premium (varsa).

Eğitici oyun — tıbbi veya terapi uygulaması değildir.

Gizlilik: https://mimi-kids-legal.web.app/privacy/
Koşullar: https://mimi-kids-legal.web.app/terms/"""

LOCALE_FULL: dict[str, str] = {"tr-TR": TR_FULL}

LOCALE_ASO: dict[str, tuple[str, str]] = {
    "en-US": (
        "Mimi: Learning World",
        "15 worlds, 14 games! Animals, ABC, feelings. Calm, sensory-friendly. Offline.",
    ),
    "en-GB": (
        "Mimi: Learning World",
        "15 worlds, 14 games! Animals, ABC, feelings. Calm, sensory-friendly. Offline.",
    ),
    "en-CA": (
        "Mimi: Learning World",
        "15 worlds, 14 games! Animals, ABC, feelings. Calm, sensory-friendly. Offline.",
    ),
    "en-AU": (
        "Mimi: Learning World",
        "15 worlds, 14 games! Animals, ABC, feelings. Calm, sensory-friendly. Offline.",
    ),
    "en-IN": (
        "Mimi: Learning World",
        "15 worlds, 14 games! Animals, ABC, feelings. Calm, sensory-friendly. Offline.",
    ),
    "en-SG": (
        "Mimi: Learning World",
        "15 worlds, 14 games! Animals, ABC, feelings. Calm, sensory-friendly. Offline.",
    ),
    "en-ZA": (
        "Mimi: Learning World",
        "15 worlds, 14 games! Animals, ABC, feelings. Calm, sensory-friendly. Offline.",
    ),
    "tr-TR": (
        "Mimi: Öğrenme Dünyası",
        "15 dünya, 14 oyun! Hayvanlar, ABC, duygular. Sakin, duyusal dostu. Offline.",
    ),
    "de-DE": (
        "Mimi: Lernwelt",
        "15 Welten, 14 Spiele! Tiere, ABC, Gefühle. Ruhig, offline, keine Werbung.",
    ),
    "fr-FR": (
        "Mimi: Monde Apprendre",
        "15 mondes, 14 jeux! Animaux, ABC, émotions. Calme, hors ligne, sans pub.",
    ),
    "fr-CA": (
        "Mimi: Monde Apprendre",
        "15 mondes, 14 jeux! Animaux, ABC, émotions. Calme, hors ligne, sans pub.",
    ),
    "es-ES": (
        "Mimi: Mundo Aprender",
        "¡15 mundos, 14 juegos! Animales, ABC, emociones. Calma, offline, sin anuncios.",
    ),
    "es-419": (
        "Mimi: Mundo Aprender",
        "¡15 mundos, 14 juegos! Animales, ABC, emociones. Calma, offline, sin anuncios.",
    ),
    "es-US": (
        "Mimi: Mundo Aprender",
        "¡15 mundos, 14 juegos! Animales, ABC, emociones. Calma, offline, sin anuncios.",
    ),
    "pt-BR": (
        "Mimi: Mundo Aprender",
        "15 mundos, 14 jogos! Animais, ABC, emoções. Calmo, offline, sem anúncios.",
    ),
    "pt-PT": (
        "Mimi: Mundo Aprender",
        "15 mundos, 14 jogos! Animais, ABC, emoções. Calmo, offline, sem anúncios.",
    ),
    "it-IT": (
        "Mimi: Mondo Impara",
        "15 mondi, 14 giochi! Animali, ABC, emozioni. Calmo, offline, senza ads.",
    ),
    "nl-NL": (
        "Mimi: Leerwereld",
        "15 werelden, 14 spellen! Dieren, ABC, gevoel. Rustig, offline, geen ads.",
    ),
    "pl-PL": (
        "Mimi: Świat Nauki",
        "15 światów, 14 gier! Zwierzęta, ABC, emocje. Spokojnie, offline, bez reklam.",
    ),
    "ru-RU": (
        "Mimi: Мир обучения",
        "15 миров, 14 игр! Животные, ABC, эмоции. Спокойно, офлайн, без рекламы.",
    ),
    "uk": (
        "Mimi: Світ навчання",
        "15 світів, 14 ігор! Тварини, ABC, емоції. Спокійно, офлайн, без реклами.",
    ),
    "ar": (
        "Mimi: عالم التعلم",
        "١٥ عالماً، ١٤ لعبة! حيوانات وحروف ومشاعر. هادئ، أوفلاين، بلا إعلانات.",
    ),
    "hi-IN": (
        "Mimi: Learning World",
        "15 दुनिया, 14 गेम! जानवर, ABC, भावना। शांत, ऑफ़लाइन, बिना विज्ञापन।",
    ),
    "bn-BD": (
        "Mimi: শেখার বিশ্ব",
        "১৫ বিশ্ব, ১৪ খেলা! প্রাণী, ABC, অনুভূতি। শান্ত, অফলাইন, বিজ্ঞাপন নেই।",
    ),
    "ur": (
        "Mimi: Learning World",
        "15 دنیا، 14 کھیل! جانور، ABC، جذبات۔ پرسکون، آف لائن، اشتہار نہیں۔",
    ),
    "ur-PK": (
        "Mimi: Learning World",
        "15 دنیا، 14 کھیل! جانور، ABC، جذبات۔ پرسکون، آف لائن، اشتہار نہیں۔",
    ),
    "zh-CN": (
        "Mimi：学习世界",
        "15个主题、每主题14款游戏！动物、字母、情绪。安静友好、离线、无广告。",
    ),
    "zh-TW": (
        "Mimi：學習世界",
        "15個主題、每主題14款遊戲！動物、字母、情緒。安靜友善、離線、無廣告。",
    ),
    "zh-HK": (
        "Mimi：學習世界",
        "15個主題、每主題14款遊戲！動物、字母、情緒。安靜友善、離線、無廣告。",
    ),
    "ja-JP": (
        "Mimi：学びの世界",
        "15テーマ×14ゲーム！動物・ABC・感情。やさしい配慮、オフライン、広告なし。",
    ),
    "ko-KR": (
        "Mimi: 학습 세계",
        "15세계, 14게임! 동물, ABC, 감정. 차분·감각친화·오프라인·광고 없음.",
    ),
    "vi": (
        "Mimi: Thế giới học",
        "15 thế giới, 14 trò! Động vật, ABC, cảm xúc. Êm, offline, không QC.",
    ),
    "th": (
        "Mimi: โลกเรียนรู้",
        "15 โลก 14 เกม! สัตว์ ABC อารมณ์ สงบ ออฟไลน์ ไม่มีโฆษณา",
    ),
    "id": (
        "Mimi: Dunia Belajar",
        "15 dunia, 14 game! Hewan, ABC, emosi. Tenang, offline, tanpa iklan.",
    ),
    "ms": (
        "Mimi: Dunia Belajar",
        "15 dunia, 14 permainan! Haiwan, ABC, emosi. Tenang, offline, tiada iklan.",
    ),
    "ms-MY": (
        "Mimi: Dunia Belajar",
        "15 dunia, 14 permainan! Haiwan, ABC, emosi. Tenang, offline, tiada iklan.",
    ),
    "fil": (
        "Mimi: Learning World",
        "15 mundo, 14 laro! Hayop, ABC, damdamin. Mahinahon, offline, walang ads.",
    ),
}

DEFAULT_TITLE = "Mimi: Learning World"
DEFAULT_SHORT = (
    "15 worlds, 14 games! Animals, ABC, feelings. Calm, sensory-friendly. Offline."
)

HEADER_TO_LOCALE: list[tuple[re.Pattern[str], str]] = [
    (re.compile(r"English — United States", re.I), "en-US"),
    (re.compile(r"English — Australia", re.I), "en-AU"),
    (re.compile(r"English — Canada", re.I), "en-CA"),
    (re.compile(r"English — United Kingdom", re.I), "en-GB"),
    (re.compile(r"English — India", re.I), "en-IN"),
    (re.compile(r"English — Singapore", re.I), "en-SG"),
    (re.compile(r"English — South Africa", re.I), "en-ZA"),
    (re.compile(r"Türkçe", re.I), "tr-TR"),
    (re.compile(r"Deutsch", re.I), "de-DE"),
    (re.compile(r"Français — France", re.I), "fr-FR"),
    (re.compile(r"French — Canada", re.I), "fr-CA"),
    (re.compile(r"Español — Spain", re.I), "es-ES"),
    (re.compile(r"Español — Latin America", re.I), "es-419"),
    (re.compile(r"Español — United States", re.I), "es-US"),
    (re.compile(r"Português — Brasil", re.I), "pt-BR"),
    (re.compile(r"Português — Portugal", re.I), "pt-PT"),
    (re.compile(r"Italiano", re.I), "it-IT"),
    (re.compile(r"Dutch", re.I), "nl-NL"),
    (re.compile(r"Polski", re.I), "pl-PL"),
    (re.compile(r"Русский", re.I), "ru-RU"),
    (re.compile(r"Ukrainian", re.I), "uk"),
    (re.compile(r"العربية", re.I), "ar"),
    (re.compile(r"हिन्दी", re.I), "hi-IN"),
    (re.compile(r"Bangla", re.I), "bn-BD"),
    (re.compile(r"اردو", re.I), "ur"),
    (re.compile(r"Chinese — Simplified", re.I), "zh-CN"),
    (re.compile(r"Chinese — Traditional", re.I), "zh-TW"),
    (re.compile(r"Chinese — Hong Kong", re.I), "zh-HK"),
    (re.compile(r"Japanese", re.I), "ja-JP"),
    (re.compile(r"Korean", re.I), "ko-KR"),
    (re.compile(r"Vietnamese", re.I), "vi"),
    (re.compile(r"Thai", re.I), "th"),
    (re.compile(r"Indonesian", re.I), "id"),
    (re.compile(r"Malay — Malaysia", re.I), "ms-MY"),
    (re.compile(r"^## Malay \(ms\)", re.I), "ms"),
    (re.compile(r"Filipino", re.I), "fil"),
    (re.compile(r"Czech", re.I), "cs-CZ"),
    (re.compile(r"Danish", re.I), "da-DK"),
    (re.compile(r"Norwegian", re.I), "no-NO"),
    (re.compile(r"Svenska", re.I), "sv-SE"),
    (re.compile(r"Greek", re.I), "el-GR"),
    (re.compile(r"Hebrew", re.I), "iw-IL"),
    (re.compile(r"Hungarian", re.I), "hu-HU"),
    (re.compile(r"Romanian", re.I), "ro"),
    (re.compile(r"Persian — Iran", re.I), "fa-IR"),
    (re.compile(r"Persian — U\.A\.E", re.I), "fa-AE"),
    (re.compile(r"Persian — Afghanistan", re.I), "fa-AF"),
    (re.compile(r"^## Persian \(fa\)", re.I), "fa"),
]

PAREN_LOCALE = re.compile(r"\(([a-z]{2}(?:-[A-Z]{2})?)\)\s*$")

CLOTHING_BLOCK = (
    "**9 CLOTHING CATEGORIES**\n"
    "Tops · Bottoms · Dresses · Outerwear · Footwear · Hats & hands · "
    "Sleepwear · Swim & sport · Dress up."
)
HOME_BLOCK = (
    "**9 HOME ZONES**\n"
    "Living room · Kitchen · Bedroom · Bathroom · Kids room · Appliances · "
    "House & garden · Parts · Home verbs."
)


def _locale_from_header(line: str) -> str | None:
    for pat, loc in HEADER_TO_LOCALE:
        if pat.search(line):
            return loc
    m = PAREN_LOCALE.search(line.strip())
    if m:
        return m.group(1)
    return None


def _retarget_body(text: str) -> str:
    text = text.replace("Mimi Kids Clothes", APP_NAME)
    text = text.replace("Mimi Kids Home", APP_NAME)
    text = text.replace("Mimi Kids Ev", APP_NAME)
    text = text.replace("Mimi Kids Daily Routine", APP_NAME)
    text = text.replace("9 CLOTHING CATEGORIES", "15 LEARNING WORLDS")
    text = text.replace("9 HOME ZONES", "15 LEARNING WORLDS")
    text = text.replace("9 HOME THEMES", "15 LEARNING WORLDS")
    text = text.replace(CLOTHING_BLOCK, WORLDS_EN)
    text = text.replace(HOME_BLOCK, WORLDS_EN)
    text = text.replace("clothing categories", "learning worlds")
    text = text.replace("home zones", "learning worlds")
    text = text.replace("every category", "every world")
    text = text.replace("every zone", "every world")
    text = text.replace("Mimi Kids: Clothes", "Mimi: Learning World")
    text = text.replace("Clothes words · 14 games", "15 worlds · calm play")
    text = text.replace("clothes words", "learning play")
    text = text.replace("Home Words", "Learning World")
    text = text.replace("home words", "learning play")
    text = text.replace("Mimi Kids: Kıyafetler", "Mimi: Öğrenme Dünyası")
    text = text.replace("Ev Kelimeleri", "Öğrenme Dünyası")
    text = text.replace("kıyafet kelimesi", "öğrenme oyunları")
    text = text.replace("ev kelimesi", "öğrenme oyunları")
    text = text.replace("Clothing vocabulary only", "Educational play only")
    text = text.replace("tops category", "learning worlds")
    text = text.replace("living room zone", "learning worlds")
    text = text.replace(
        "explore **tops, bottoms, dresses, coats, shoes, hats, pajamas, swimwear, and dress-up**",
        "explore **15 learning worlds** — animals, food, routines, ABC, emotions, and more",
    )
    text = text.replace(
        "explore **rooms, furniture, toys, appliances, garden paths, and everyday home verbs**",
        "explore **15 learning worlds** — animals, food, routines, ABC, emotions, and more",
    )
    text = text.replace("**1 free category**", "**all 15 worlds free**")
    text = text.replace("**3 free categories**", "**all 15 worlds**")
    text = text.replace("1 free category", "all worlds free to explore")
    text = text.replace("unlock all categories", "optional premium extras")
    text = text.replace("unlock all zones", "optional premium extras")
    return text


def _sync_length_tags(raw: str) -> str:
    raw = re.sub(
        r"`([^`]+)` · \*\*\d+/30\*\*",
        lambda m: f"`{m.group(1)}` · **{len(m.group(1))}/30**",
        raw,
    )
    raw = re.sub(
        r"`([^`]+)` · \*\*\d+/80\*\*",
        lambda m: f"`{m.group(1)}` · **{len(m.group(1))}/80**",
        raw,
    )
    return raw


def _replace_truncated_full_sections(raw: str) -> str:
    marker = "### Full description (Google Play & App Store)\n\n"

    def repl(m: re.Match[str]) -> str:
        body = m.group(1)
        compact = re.sub(r"\s+", " ", body).strip()
        if "öğrenme oyunları" in body or "15 ÖĞRENME" in body or "15 dünya" in body:
            body = TR_FULL
        elif (
            len(compact) < 320
            or "tops, bottoms" in body
            or "Living room · Kitchen" in body
            or "ev kelimesi" in body
            or "kıyafet" in body.lower()
        ):
            body = EN_FULL
        return marker + body + m.group(2)

    return re.sub(
        rf"{re.escape(marker)}([\s\S]*?)(\n\n---|\n### Category|\Z)",
        repl,
        raw,
    )


def _split_sections(raw: str) -> list[str]:
    return re.split(r"(?m)^(?=## (?!#))", raw)


def _refresh_titles_shorts(raw: str) -> str:
    parts = _split_sections(raw)
    out: list[str] = []
    for part in parts:
        if not part.strip().startswith("## "):
            out.append(part)
            continue
        first = part.split("\n", 1)[0]
        if "Play Console checklist" in first:
            out.append(part)
            continue
        locale = _locale_from_header(first)
        if locale:
            title, short = LOCALE_ASO.get(locale, (DEFAULT_TITLE, DEFAULT_SHORT))
            part = re.sub(
                r"(### Google Play title\n)`[^`]+` · \*\*\d+/30\*\*",
                f"### Google Play title\n`{title}` · **{len(title)}/30**",
                part,
                count=1,
            )
            part = re.sub(
                r"(### Google Play short description\n)`[^`]+` · \*\*\d+/80\*\*",
                f"### Google Play short description\n`{short}` · **{len(short)}/80**",
                part,
                count=1,
            )
        out.append(part)
    return "".join(out)


def _patch_listing_md() -> None:
    raw = LISTING.read_text(encoding="utf-8")
    raw = raw.replace(
        "# Store listing — Mimi Kids Clothes",
        f"# Store listing — {APP_NAME}",
        1,
    )
    raw = raw.replace(
        "**Brand on device:** `Mimi Kids Clothes` (unchanged).",
        f"**Brand on device:** `{APP_NAME}`.",
        1,
    )
    raw = _retarget_body(raw)
    raw = re.sub(
        r"\*\*Align with store art:\*\*.*\n",
        "**Align with store art:** 15 learning worlds · **14 hub games** · "
        "**11 languages** · offline · no ads · all worlds free in v0.1.\n",
        raw,
        count=1,
    )
    promo = (
        "Explore 15 calm worlds with Mimi—14 games in each, from animals to ABC. "
        "Sensory-friendly, no ads. Offline."
    )
    raw = re.sub(
        r"(### App Store subtitle\n)`[^`]+` · \*\*\d+/30\*\*",
        "### App Store subtitle\n`15 worlds · calm play` · **20/30**",
        raw,
        count=1,
    )
    raw = re.sub(
        r"(### App Store keywords\n)`[^`]+` · \*\*\d+/100\*\*",
        "### App Store keywords\n"
        "`toddler,preschool,learning,animals,abc,emotions,sensory,offline,no ads,mimi` "
        "· **78/100**",
        raw,
        count=1,
    )
    raw = re.sub(
        r"(### App Store promotional text\n)`[^`]+` · \*\*\d+/170\*\*",
        rf"\1`{promo}` · **{len(promo)}/170**",
        raw,
        count=1,
    )
    raw = re.sub(
        r"(## English — United States \(default\)[\s\S]*?"
        r"### Full description \(Google Play & App Store\)\n\n)[\s\S]*?(?=\n### Category)",
        rf"\1{EN_FULL}\n\n",
        raw,
        count=1,
    )
    raw = re.sub(
        r"(## Türkçe — Turkey \(tr-TR\)[\s\S]*?"
        r"### Full description \(Google Play & App Store\)\n\n)[\s\S]*?(?=\n---)",
        rf"\1{TR_FULL}\n\n",
        raw,
        count=1,
    )
    raw = _replace_truncated_full_sections(raw)
    raw = _refresh_titles_shorts(raw)
    raw = _retarget_body(raw)
    raw = _sync_length_tags(raw)
    LISTING.write_text(raw, encoding="utf-8")
    print("patched", LISTING)


def _export_locale_files() -> None:
    text = LISTING.read_text(encoding="utf-8")
    sections = _split_sections(text)
    LISTINGS_DIR.mkdir(parents=True, exist_ok=True)
    exported = 0
    for sec in sections:
        if not sec.strip().startswith("## "):
            continue
        first_line = sec.split("\n", 1)[0]
        if "Play Console checklist" in first_line:
            continue
        locale = _locale_from_header(first_line)
        if not locale:
            continue
        title_m = re.search(r"### Google Play title\n`([^`]+)`", sec)
        short_m = re.search(r"### Google Play short description\n`([^`]+)`", sec)
        full_m = re.search(
            r"### Full description \(Google Play & App Store\)\n\n([\s\S]*?)(?=\n---|\n## |\Z)",
            sec,
        )
        if locale in LOCALE_ASO:
            title, short = LOCALE_ASO[locale]
        else:
            title = title_m.group(1) if title_m else DEFAULT_TITLE
            short = short_m.group(1) if short_m else DEFAULT_SHORT
        if locale in LOCALE_FULL:
            full = LOCALE_FULL[locale]
        else:
            full = full_m.group(1).strip() if full_m else EN_FULL
            if len(full) < 200 or "kıyafet" in full.lower() or "tops ·" in full:
                full = EN_FULL
        full = _retarget_body(full)
        if len(title) > 30:
            print(f"WARN title>{30} {locale}: {title!r}", file=sys.stderr)
        if len(short) > 80:
            print(f"WARN short>{80} {locale}: {short!r}", file=sys.stderr)
        out = LISTINGS_DIR / f"{locale}.md"
        out.write_text(
            f"""# {locale} — Google Play listing

## App name
{APP_NAME}

## Title (≤30 chars for icon row)
{title}

## Short description (≤80 chars)
{short}

## Full description

{full}
""",
            encoding="utf-8",
        )
        exported += 1
    print(f"exported {exported} files -> {LISTINGS_DIR}")


def main() -> int:
    _patch_listing_md()
    _export_locale_files()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())