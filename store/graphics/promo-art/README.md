# Kaynak posterler (JPG)

`promo-01-hero.jpg` … `promo-10-trust.jpg` ve `promo-feature-1024x500.jpg`.

Yeniden üretmek için `store/graphics/promo_ai_prompts.py` metinlerini GenerateImage ile çalıştırın, çıktıları Cursor `assets/` klasörüne kaydedin, sonra:

```bash
python store/install_promo_art.py
python store/graphics/rebuild_store_graphics.py
```