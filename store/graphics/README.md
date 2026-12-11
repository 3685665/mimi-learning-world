# Play Store graphics (Mimi Learning World)

Upload under **Mağaza girişleri → Varsayılan mağaza girişi**:

| Alan | Dosya | Boyut |
|------|--------|--------|
| Uygulama simgesi | `icon-512.png` | 512×512 |
| Özellik grafiği | `feature-1024x500.png` | 1024×500 |
| Telefon | `screenshots/phone-1.png` … `phone-10.png` | 1920×1080 |
| 7" tablet | `tablet7-*.png` | 1920×1080 |
| 10" tablet | `tablet10-*.png` | 2560×1440 |

## Screenshot story (1 → 10, ASO order)

Export order is defined in `make_screenshots.py` (see `ASO_SCREENSHOT_PLAYBOOK.md`).

| # | Source art | Message |
|---|------------|---------|
| 1 | `promo-01-hero` | Hero · 15 topics · 14 games |
| 2 | `promo-04-play` | Core gameplay · tap & match |
| 3 | `promo-02-five-games` | 14 game modes |
| 4 | `promo-08-school` | ABC & numbers |
| 5 | `promo-03-park` | Animals & skills |
| 6 | `promo-05-kitchen` | Feelings |
| 7 | `promo-07-home` | Home exploration |
| 8 | `promo-06-town` | Vehicles |
| 9 | `promo-09-wonder` | Weather & jobs |
| 10 | `promo-10-trust` | Trust & safety |

**Google Play phone max: 8 images.** Recommended: **1, 2, 3, 4, 5, 7, 8, 10**.

Kaynak JPG: `promo-art/promo-*.jpg` — değiştirdikten sonra:

```bash
python store/graphics/rebuild_store_graphics.py
```

Yeni AI posterleri için metinler: `promo_ai_prompts.py`.