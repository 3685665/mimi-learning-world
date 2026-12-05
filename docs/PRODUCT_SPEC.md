# MIMI LEARNING WORLD

Product Requirements & Technical Development Specification (source of truth for implementation).

This document is maintained in the repository alongside code. For the full text, see the project brief used to bootstrap v0.1.

## Summary

| Area | Detail |
|------|--------|
| Product | Standalone educational mobile game |
| Tech | Flutter / Dart, offline-first |
| Platforms | Android phone/tablet, iOS phone/iPad |
| Content | 15 categories, 75 mini games |
| State | Riverpod |
| Navigation | GoRouter |
| Persistence | Drift + SQLite, SharedPreferences |
| Audio / TTS | just_audio, flutter_tts (optional) |

## Categories (5 games each)

1. Animals — match, shadows, homes, sounds, food  
2. Food — fruit match, fruit/vegetable, plate, grocery, color  
3. Daily routines — teeth, hands, morning, bedtime, toilet  
4. Clothes — dress up, socks, weather, sort, wardrobe  
5. Colors & shapes — color match, shape puzzle, find color, picture, sort  
6. Vehicles — match, land/air/sea, complete, sounds, traffic  
7. Emotions — match, name, how I feel, what helps, stories  
8. Home — room sort, clean room, find object, kitchen, safety  
9. Social skills — hello, help, turns, conversations, space  
10. ABC & letters — letter match, find, sounds, first letter, puzzle  
11. Numbers — match, count, quantity, missing, addition  
12. My body — parts, face, puzzle, senses, actions  
13. Weather & seasons — match, dress, season sort, puzzle, build a day  
14. People & professions — match, tools, who does what, dress worker, helpers  
15. Shopping & money — list, find product, checkout, coins, budget  

## Core product principles

1. No time pressure  
2. No punishment for incorrect answers  
3. No forced progression  
4. No compulsory speech or eye contact  
5. No unexpected sounds or flashing  
6. Activities repeatable  
7. Child chooses activities  
8. Parents control sensory settings  
9. Visual instructions over long text  
10. Per-game difficulty configuration  

## Implementation map

| PRD area | Code location |
|----------|----------------|
| Game catalog | `assets/data/game_catalog.json` |
| Mini game contract | `lib/features/games/engine/` |
| Drift tables | `lib/core/database/app_database.dart` |
| Child profiles | `lib/data/repositories/child_profile_repository.dart` |
| Sessions / progress | `lib/data/repositories/game_session_repository.dart` |
| Parent PIN | `lib/features/parent_dashboard/parent_gate.dart` |
| Routes | `lib/app/router/app_router.dart` |

---

*Expand this file with the complete PRD sections (design system, QA, release) as the product matures.*