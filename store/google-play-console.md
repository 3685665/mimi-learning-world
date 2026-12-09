# Google Play Console — Mimi Learning World

Checklist to apply the store strategy after each release. Copy for listings lives in `store/listing.md` and `store/listings/*.md`.

## Store listing (ASO)

1. **Grow → Store presence → Main store listing**
   - Default language: **English (United States)** — paste from `store/listings/en-US.md`
   - **Short description** must be ≤80 characters (do not trim words manually; use the file).
   - **Full description** — first paragraph must state: calm **learning worlds**, sensory-friendly, offline, no ads, no account.

2. **Store listing translations**
   - Add or update locales (87 Play locales; 11 in-app languages). Files: `store/listings/<locale>.md`
   - Do not leave Turkish empty if default is English — TR is a primary market.

3. **Graphics** (add under `store/graphics/` when ready)
   - Upload `icon-512.png`, `feature-1024x500.png`, `screenshots/phone-*.png`

4. **Category**
   - Primary: **Education**
   - Tags (if offered): Kids, Offline, No ads

5. **Contact details**
   - Privacy: https://mimi-kids-legal.web.app/privacy/
   - Terms: https://mimi-kids-legal.web.app/terms/

## Target audience and content

- **Target audience**: Ages **5 and under** and/or **6–8** per your content survey.
- **Designed for Families**: Opt in when eligible; app has caregiver gate before purchases and settings.
- **Ads**: App contains **no ads** — declare accordingly.
- **Do not claim**: autism therapy, medical diagnosis, or guaranteed educational outcomes.

## Regenerate listing files

After editing `store/listing.md` or ASO strings in `migrate_learning_world_listing_aso.py`:

```bash
python store/migrate_learning_world_listing_aso.py
python store/validate_listing.py
```