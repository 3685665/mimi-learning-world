# Play Store graphics (Mimi Learning World)

Upload under **Mağaza girişleri → Varsayılan mağaza girişi**:

| Alan | Dosya | Boyut |
|------|--------|--------|
| Uygulama simgesi | `icon-512.png` | 512×512 |
| Özellik grafiği | `feature-1024x500.png` | 1024×500 |
| Telefon | `screenshots/phone-1.png` … `phone-10.png` | 1920×1080 |
| 7" tablet | `tablet7-*.png` | 1920×1080 |
| 10" tablet | `tablet10-*.png` | 2560×1440 |

## Screenshot hikâyesi (1 → 10)

| # | Dosya | İçerik |
|---|--------|--------|
| 1 | `promo-01-hero` | 15 konu · 5 oyun · çok dil |
| 2 | `promo-02-five-games` | Keşfet, Dinle, Eşleştir, Boya, Yapboz |
| 3 | `promo-03-park` | Hayvanlar |
| 4 | `promo-04-play` | Yemek |
| 5 | `promo-05-kitchen` | Duygular |
| 6 | `promo-06-town` | Taşıtlar |
| 7 | `promo-07-home` | Ev |
| 8 | `promo-08-school` | ABC & sayılar |
| 9 | `promo-09-wonder` | Hava & meslekler |
| 10 | `promo-10-trust` | Offline, reklamsız, ebeveyn kapısı |

**Google Play telefon limiti: 8 görsel.** Önerilen set: **1, 2, 3, 4, 5, 7, 8, 10**.

Kaynak JPG: `promo-art/promo-*.jpg` — değiştirdikten sonra:

```bash
python store/graphics/rebuild_store_graphics.py
```

Yeni AI posterleri için metinler: `promo_ai_prompts.py`.