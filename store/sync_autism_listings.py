"""Generate store/listings/*.md from tr-TR template (autism-focused ASO, Play limits)."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

STORE = Path(__file__).parent
LISTINGS = STORE / "listings"
TR_PATH = LISTINGS / "tr-TR.md"
BODIES_PATH = STORE / "listing_full_bodies.json"

PRIVACY = "https://mimi-kids-legal.web.app/privacy/"
TERMS = "https://mimi-kids-legal.web.app/terms/"

# Play title (≤30) and short (≤80) per language — no Mimi; autism-focused.
ASO: dict[str, tuple[str, str]] = {
    "en": (
        "Games for Autistic Kids",
        "Calm learning for autistic kids: 15 worlds, 14 games. No ads, offline.",
    ),
    "de": (
        "Spiele für autist. Kinder",
        "Ruhiges Lernen für autistische Kinder: 15 Welten, 14 Spiele. Ohne Werbung.",
    ),
    "fr": (
        "Jeux enfants autistes",
        "Apprentissage calme pour enfants autistes : 15 mondes, 14 jeux. Sans pub.",
    ),
    "es": (
        "Juegos niños autistas",
        "Aprendizaje tranquilo: 15 mundos, 14 juegos. Sin anuncios, sin conexión.",
    ),
    "pt": (
        "Jogos para autistas",
        "Aprendizagem calma: 15 mundos, 14 jogos. Sem anúncios, offline.",
    ),
    "pt-PT": (
        "Jogos para autistas",
        "Aprendizagem calma: 15 mundos, 14 jogos. Sem anúncios, offline.",
    ),
    "it": (
        "Giochi bambini autistici",
        "Apprendimento calmo: 15 mondi, 14 giochi. Senza ads, offline.",
    ),
    "nl": (
        "Spellen autist. kinderen",
        "Rustig leren: 15 werelden, 14 spellen. Geen ads, offline.",
    ),
    "pl": (
        "Gry dla autystycznych",
        "Spokojna nauka: 15 światów, 14 gier. Bez reklam, offline.",
    ),
    "ru": (
        "Игры для аутистов",
        "Спокойное обучение: 15 миров, 14 игр. Без рекламы, офлайн.",
    ),
    "uk": (
        "Ігри для аутистів",
        "Спокійне навчання: 15 світів, 14 ігор. Без реклами, офлайн.",
    ),
    "ar": (
        "ألعاب للأطفال التوحد",
        "تعلّم هادئ: ١٥ عالماً و١٤ لعبة. بلا إعلانات، أوفلاين.",
    ),
    "hi": (
        "ऑटिज़्म बच्चों के खेल",
        "शांत सीख: 15 दुनिया, 14 खेल। बिना विज्ञापन, ऑफ़लाइन।",
    ),
    "bn": (
        "অটিস্টিক শিশুদের গেম",
        "শান্ত শেখা: ১৫ বিশ্ব, ১৪ খেলা। বিজ্ঞাপন নেই, অফলাইন।",
    ),
    "ur": (
        "آٹزم بچوں کے کھیل",
        "پرسکون سیکھنا: 15 دنیا، 14 کھیل۔ بغیر اشتہار، آف لائن۔",
    ),
    "zh-CN": (
        "自闭症儿童游戏",
        "宁静学习：15个主题、每主题14款游戏。无广告，可离线。",
    ),
    "zh-TW": (
        "自閉症兒童遊戲",
        "寧靜學習：15個主題、每主題14款遊戲。無廣告，可離線。",
    ),
    "ja": (
        "自閉症の子のゲーム",
        "やさしい学び：15テーマ×14ゲーム。広告なし、オフライン。",
    ),
    "ko": (
        "자폐 아동을 위한 게임",
        "차분한 학습: 15세계, 14게임. 광고 없음, 오프라인.",
    ),
    "vi": (
        "Trò chơi trẻ tự kỷ",
        "Học êm: 15 thế giới, 14 trò. Không QC, offline.",
    ),
    "th": (
        "เกมเด็กออทิสติก",
        "เรียนรู้สงบ: 15 โลก 14 เกม ไม่มีโฆษณา ออฟไลน์",
    ),
    "id": (
        "Game anak autis",
        "Belajar tenang: 15 dunia, 14 game. Tanpa iklan, offline.",
    ),
    "ms": (
        "Permainan kanak autis",
        "Belajar tenang: 15 dunia, 14 permainan. Tiada iklan, offline.",
    ),
    "tr": (
        "Otistik Çocuklar İçin Oyunlar",
        "Otistik çocuklar için sakin öğrenme: 15 dünya, 14 oyun. Reklamsız, çevrimdışı.",
    ),
    "cs": ("Hry pro autistické děti", "Klidné učení: 15 světů, 14 her. Bez reklam, offline."),
    "da": ("Spil for autistiske børn", "Rolig læring: 15 verdener, 14 spil. Ingen reklamer, offline."),
    "sv": ("Spel för autistiska barn", "Lugnt lärande: 15 världar, 14 spel. Inga annonser, offline."),
    "no": ("Spill for autistiske barn", "Rolig læring: 15 verdener, 14 spill. Uten reklame, offline."),
    "fi": ("Pelit autistisille lapsille", "Rauhallinen oppiminen: 15 maailmaa, 14 peliä. Ei mainoksia."),
    "el": ("Παιχνίδια αυτιστικών παιδιών", "Ήρεμη μάθηση: 15 κόσμοι, 14 παιχνίδια. Χωρίς διαφημίσεις."),
    "he": ("משחקים לילדים אוטיסטים", "למידה רגועה: 15 עולמות, 14 משחקים. ללא פרסומות, אופליין."),
    "hu": ("Autista gyerekek játékai", "Nyugodt tanulás: 15 világ, 14 játék. Nincs reklám, offline."),
    "ro": ("Jocuri copii autiști", "Învățare calmă: 15 lumi, 14 jocuri. Fără reclame, offline."),
    "fa": ("بازی کودکان اوتیستیک", "یادگیری آرام: ۱۵ دنیا، ۱۴ بازی. بدون تبلیغ، آفلاین."),
    "sk": ("Hry pre autistické deti", "Pokojné učenie: 15 svetov, 14 hier. Bez reklám, offline."),
    "sl": ("Igre za avtistične otroke", "Mirno učenje: 15 svetov, 14 iger. Brez oglasov, offline."),
    "hr": ("Igre za autističnu djecu", "Mirno učenje: 15 svjetova, 14 igara. Bez oglasa, offline."),
    "bg": ("Игри за аутистични деца", "Спокойно учене: 15 свята, 14 игри. Без реклами, офлайн."),
    "sr": ("Игре за аутистичну децу", "Мирно учење: 15 светова, 14 игара. Без рекламе, офлајн."),
    "mk": ("Игри за аутистички деца", "Мирно учење: 15 светови, 14 игри. Без реклами, офлајн."),
    "lt": ("Žaidimai autistiškiems vaikams", "Ramus mokymasis: 15 pasaulių, 14 žaidimų. Be reklamų."),
    "lv": ("Spēles autistiskiem bērniem", "Miers mācībās: 15 pasaules, 14 spēles. Bez reklāmām, offline."),
    "et": ("Mängud autistlikele lastele", "Rahulik õpe: 15 maailma, 14 mängu. Reklaamid puuduvad."),
    "ca": ("Jocs per a nens autistes", "Aprenentatge tranquil: 15 mons, 14 jocs. Sense anuncis."),
    "gl": ("Xogos para nenos autistas", "Aprendizaxe tranquila: 15 mundos, 14 xogos. Sen anuncios."),
    "eu": ("Autismo umeentzako jokoak", "Ikaskuntza lasaia: 15 mundu, 14 joko. Iragarkirik gabe."),
    "af": ("Speletjies outistiese kinders", "Rustige leer: 15 wêrelde, 14 speletjies. Geen advertensies."),
    "sq": ("Loja për fëmijë autikë", "Mësim i qetë: 15 botë, 14 lojëra. Pa reklama, offline."),
    "az": ("Autist uşaqlar üçün oyun", "Sakit öyrənmə: 15 dünya, 14 oyun. Reklam yoxdur, oflayn."),
    "be": ("Гульні для аўтыстаў", "Спакойнае навучанне: 15 светаў, 14 гульняў. Без рэкламы."),
    "hy": ("Խաղեր աուտիստական երեխաների", "Հանգիստ ուսուցում. 15 աշխարհ, 14 խաղ։ Առանց գովազդի։"),
    "ka": ("თამაშები ავტისტური ბავშვებისთვის", "მშვიდი სწავლა: 15 სამყარო, 14 თამაში. რეკლამის გარეშე."),
    "kk": ("Аутист балаларға арналған ойын", "Тыныш оқу: 15 әлем, 14 ойын. Жарнамасыз, офлайн."),
    "ky": ("Аутист балдар үчүн оюн", "Тынч окутуу: 15 дүйнө, 14 оюн. Жарнамасыз, офлайн."),
    "km": ("ហ្គេមកុមារអូទិសធម៌", "រៀនស្ងប់ស្ងាត់: ១៥ ពិភព ១៤ ល្បែង។ គ្មានពាណិជ្ជកម្ម។"),
    "lo": ("ເກມເດັກອອກຕິສ", "ຮຽນຮູ້ສະຫງົບ: 15 ໂລກ 14 ເກມ. ບໍ່ມີໂຄສະນາ."),
    "mn": ("Аутист хүүхдийн тоглоом", "Тайван суралцах: 15 ертөнц, 14 тоглоом. Зар сурталчилгаагүй."),
    "my": ("အော်တစ်စmlink ကလေးများဂိမ်း", "ငြိမ်းသက်စွာ လေ့လာ: ၁၅ ကမ္ဘာ ၁၄ ဂိမ်း။ ကြော်ငြာမပါ။"),
    "ne": ("अटिज्म बालबालिकाका खेल", "शान्त सिकाइ: १५ संसार, १४ खेल। विज्ञापन छैन, अफलाइन।"),
    "si": ("ඔටිසම් ළමා ක්‍රීඩා", "සන්සුන් ඉගෙනීම: ලෝක 15, ක්‍රීඩා 14. දැන්වීම් නැත."),
    "kn": ("ಮಕ್ಕಳ ಆಟಿಸ್ಟಿಕ್ ಆಟಗಳು", "ಶಾಂತ ಕಲಿಕೆ: 15 ಪ್ರಪಂಚ, 14 ಆಟ. ಜಾಹೀರಾತು ಇಲ್ಲ."),
    "gu": ("ઑટિઝમ બાળકોની રમતો", "શાંત શિક્ષણ: 15 વિશ્વ, 14 રમત. જાહેરાત નહીં, ઑફલાઇન."),
    "pa": ("ਆਟਿਜ਼ਮ ਬੱਚਿਆਂ ਦੇ ਖੇਡ", "ਸ਼ਾਂਤ ਸਿਖਲਾਈ: 15 ਸੰਸਾਰ, 14 ਖੇਡ। ਬਿਨਾਂ ਇਸ਼ਤਿਹਾਰ।"),
    "mr": ("ऑटिझम मुलांचे खेळ", "शांत शिक्षण: 15 जग, 14 खेळ. जाहिराती नाहीत, ऑफलाइन."),
    "ml": ("ഓട്ടിസം കുട്ടികളുടെ കളികൾ", "ശാന്ത പഠനം: 15 ലോകങ്ങൾ, 14 കളി. പരസ്യമില്ല."),
    "ta": ("ஆட்டிசம் குழந்தைகள் விளையாட்டு", " அமைதியான கற்றல்: 15 உலகங்கள், 14 விளையாட்டு."),
    "te": ("ఆటిజం పిల్లల ఆటలు", "ప్రశాంత అభ్యాసం: 15 ప్రపంచాలు, 14 ఆటలు. ప్రకటనలు లేవు."),
    "am": ("ለአውቲስቲክ ህጻናት ጨዋታዎች", "ሰላማዊ ትምህርት: 15 ዓለሞች 14 ጨዋታ። ማስታወቂያ የለም።"),
    "sw": ("Michezo watoto autism", "Kujifunza kwa utulivu: ulimwengu 15, michezo 14. Hakuna matangazo."),
    "zu": ("Imidlalo yezingane ze-autism", "Ukufunda okuthulile: imimoya 15, imidlalo 14. Akukho izikhangiso."),
    "fil": ("Laro para sa autistic", "Mahinahong pag-aaral: 15 mundo, 14 laro. Walang ads, offline."),
    "rm": ("Gieus per uffants autists", "Emprendissadi calm: 15 munds, 14 gieus. Senza reclomas."),
    "is": ("Leikir fyrir einhverfa börn", "Róleg nám: 15 heimar, 14 leikir. Engar auglýsingar."),
}

# Map each Play locale file → language key in ASO + translator.
LOCALE_LANG: dict[str, str] = {
    "tr-TR": "tr",
    "en-US": "en",
    "en-GB": "en",
    "en-CA": "en",
    "en-AU": "en",
    "en-IN": "en",
    "en-SG": "en",
    "en-ZA": "en",
    "de-DE": "de",
    "fr-FR": "fr",
    "fr-CA": "fr",
    "es-ES": "es",
    "es-419": "es",
    "es-US": "es",
    "pt-BR": "pt",
    "pt-PT": "pt-PT",
    "it-IT": "it",
    "nl-NL": "nl",
    "pl-PL": "pl",
    "ru-RU": "ru",
    "uk": "uk",
    "ar": "ar",
    "hi-IN": "hi",
    "bn-BD": "bn",
    "ur": "ur",
    "zh-CN": "zh-CN",
    "zh-TW": "zh-TW",
    "zh-HK": "zh-TW",
    "ja-JP": "ja",
    "ko-KR": "ko",
    "vi": "vi",
    "th": "th",
    "id": "id",
    "ms": "ms",
    "ms-MY": "ms",
    "fil": "fil",
    "cs-CZ": "cs",
    "da-DK": "da",
    "sv-SE": "sv",
    "no-NO": "no",
    "fi-FI": "fi",
    "el-GR": "el",
    "iw-IL": "he",
    "hu-HU": "hu",
    "ro": "ro",
    "fa": "fa",
    "fa-IR": "fa",
    "fa-AE": "fa",
    "fa-AF": "fa",
    "sk": "sk",
    "sl": "sl",
    "hr": "hr",
    "bg": "bg",
    "sr": "sr",
    "mk-MK": "mk",
    "lt": "lt",
    "lv": "lv",
    "et": "et",
    "ca": "ca",
    "gl-ES": "gl",
    "eu-ES": "eu",
    "af": "af",
    "sq": "sq",
    "az-AZ": "az",
    "be": "be",
    "hy-AM": "hy",
    "ka-GE": "ka",
    "kk": "kk",
    "ky-KG": "ky",
    "km-KH": "km",
    "lo-LA": "lo",
    "mn-MN": "mn",
    "my-MM": "my",
    "ne-NP": "ne",
    "si-LK": "si",
    "kn-IN": "kn",
    "gu": "gu",
    "pa": "pa",
    "mr-IN": "mr",
    "ml-IN": "ml",
    "ta-IN": "ta",
    "te-IN": "te",
    "am": "am",
    "sw": "sw",
    "zu": "zu",
    "rm": "rm",
    "is-IS": "is",
}

# deep-translator Google language codes (iw → he)
TRANSLATE_TARGET: dict[str, str] = {
    "zh-CN": "zh-CN",
    "zh-TW": "zh-TW",
    "pt-PT": "pt",
    "pt": "pt",
    "he": "iw",
    "fil": "tl",
}


def _parse_tr_full() -> str:
    text = TR_PATH.read_text(encoding="utf-8")
    m = re.search(r"## Full description\n\n([\s\S]*)", text)
    if not m:
        raise SystemExit("tr-TR.md: missing full description")
    return m.group(1).strip()


def _load_bodies() -> dict[str, str]:
    if BODIES_PATH.is_file():
        return json.loads(BODIES_PATH.read_text(encoding="utf-8"))
    return {}


def _english_full_template() -> str:
    """Canonical English full description (same structure as tr-TR)."""
    return """A calm learning app designed for autistic children, children on the autism spectrum, and young learners who are sensitive to sensory processing. There are no loud rewards, no time pressure, and no punishment for wrong answers—only predictable screens, large watercolor visuals, and activities children can repeat at their own pace.

Suitable for children with special needs, developmental differences, and preschoolers; especially families who prefer visual learning and support with routines and emotions.

WHO IS IT FOR?
• Children on the autism spectrum and their siblings
• Families who want to avoid sensory overload
• Children who learn without being forced to speak
• Parents looking for calm practice at home or while traveling (not a therapy app)

WHY IS IT DIFFERENT?
• No timers — less panic and pressure
• No penalties or harsh sounds for wrong answers
• No forced progression — the child picks worlds and games
• Visual guidance instead of long text blocks
• No surprise ads, pop-ups, or account sign-up
• Works fully offline after download

15 LEARNING WORLDS — real everyday themes
1. Animals — names, sounds, matching
2. Food — fruit and vegetables, plate, grocery words
3. Daily routines — teeth, hand washing, morning, bedtime, toilet steps
4. Clothes — dressing, weather-appropriate choices
5. Colors & shapes — color matching, shape puzzles
6. Vehicles — land, air, sea, sounds, traffic
7. Emotions — facial expressions, how I feel, what helps
8. Home — tidying rooms, kitchen, safety
9. Social skills — greetings, waiting turns, asking for help, personal space
10. ABC — letter matching, first sounds, simple words
11. Numbers — counting, quantity, missing numbers, light addition
12. Body — face and body parts, senses, actions
13. Weather & seasons — dressing, seasons, building a day
14. Professions — who does what, tool matching
15. Shopping — lists, finding products, simple money concepts

14 GAME MODES IN EVERY WORLD
Explore — browse cards freely, hear names
Listen — find the word from an audio clue
Match — join pairs that go together
Color — calm coloring, motor practice
Puzzle — complete the picture
Find it — point to the right object
Memory — low-pressure matching pairs
Colors — sort by color groups
Count — count objects
Big & Small — size concepts
Word list — visual vocabulary bank
Picture–word — match image and word
Group photo — collect items from one category
Word sticker — sticker word activity

EMOTIONAL & SOCIAL SUPPORT
The Emotions and Social Skills worlds cover topics many autistic children need—how I feel, how to ask for help, what taking turns means—with visual, repeatable mini games. Speaking or eye contact is never required.

PARENTS & CAREGIVERS
• Parent gate — purchases and settings stay behind caregiver control
• Sensory settings — adjust sound and visual intensity
• No personal data collected
• No ads

11 LANGUAGES
Spoken words and labels; choose language inside the app (11 languages total).

PRICING & ACCESS
All 15 worlds are available to explore. Optional premium content or purchases may be offered; sensitive actions stay behind caregiver approval.

IMPORTANT
This app is educational play only. It does not diagnose, treat, or claim to improve autism. It is not a substitute for medical, psychological, or therapy programs. Caregiver confirmation is a brief pause—not a professional security lock.

Privacy policy: https://mimi-kids-legal.web.app/privacy/
Terms of use: https://mimi-kids-legal.web.app/terms/"""


def _get_full_body(lang: str, bodies: dict[str, str], tr_full: str) -> str:
    if lang == "tr":
        return tr_full
    if lang in bodies and len(bodies[lang]) > 400:
        return bodies[lang]
    if lang == "en" or not bodies:
        return _english_full_template()
    return bodies.get(lang, _english_full_template())


def _trim_short(s: str, max_len: int = 80) -> str:
    if len(s) <= max_len:
        return s
    cut = s[: max_len - 1].rsplit(" ", 1)[0]
    return cut + "…" if len(cut) > 40 else s[:max_len]


def _trim_title(s: str, max_len: int = 30) -> str:
    if len(s) <= max_len:
        return s
    cut = s[: max_len - 1].rsplit(" ", 1)[0]
    return cut[:max_len]


def write_listing(locale: str, title: str, short: str, full: str) -> None:
    title = _trim_title(title)
    short = _trim_short(short)
    if len(title) > 30:
        print(f"ERROR title {locale} {len(title)}: {title!r}", file=sys.stderr)
    if len(short) > 80:
        print(f"ERROR short {locale} {len(short)}: {short!r}", file=sys.stderr)
    app_name = title
    out = LISTINGS / f"{locale}.md"
    out.write_text(
        f"""# {locale} — Google Play listing

## App name
{app_name}

## Title (≤30 chars for icon row)
{title}

## Short description (≤80 chars)
{short}

## Full description

{full}
""",
        encoding="utf-8",
    )


def main() -> int:
    tr_full = _parse_tr_full()
    bodies = _load_bodies()
    if "en" not in bodies:
        bodies["en"] = _english_full_template()
    locales = sorted(LOCALE_LANG.keys())
    missing = [p.stem for p in LISTINGS.glob("*.md") if p.stem not in LOCALE_LANG]
    for loc in missing:
        # Default unmapped locales to English body + en ASO if any file extra
        LOCALE_LANG.setdefault(loc, "en")

    all_files = {p.stem for p in LISTINGS.glob("*.md")}
    for loc in sorted(all_files):
        lang = LOCALE_LANG.get(loc, "en")
        title, short = ASO.get(lang, ASO["en"])
        full = _get_full_body(lang, bodies, tr_full)
        write_listing(loc, title, short, full)
    print(f"Wrote {len(all_files)} listings -> {LISTINGS}")
    errs = []
    for loc in all_files:
        lang = LOCALE_LANG.get(loc, "en")
        title, short = ASO.get(lang, ASO["en"])
        if len(_trim_title(title)) > 30:
            errs.append(f"{loc} title")
        if len(_trim_short(short)) > 80:
            errs.append(f"{loc} short")
    if errs:
        print("Length issues:", ", ".join(errs), file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())