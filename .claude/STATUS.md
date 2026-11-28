# STATUS — Ratocalypse 2.5

> Prowadzi Prowadzący. **Punkt kontrolny** (między znacznikami) hook wstrzykuje na starcie każdej sesji — nadpisuj go przy każdej bramce, nie dopisuj; do ~25 linii.
> Reszta pliku jest czytana na żądanie (`/stan`). Dziennik zamkniętego zadania przenosi się do jego planu (`.claude/plans/<ID>.md`, sekcja „Dziennik bramek”).
> Etapy: 0 Pomysł · 1 Specyfikacja · 2 Plan · 3a Kod · 3b Integracja · 4 Weryfikacja · 5 Zamknięcie · 6+7 Akceptacja i commit · 8 Push

<!-- CHECKPOINT -->
## Punkt kontrolny

| | |
|---|---|
| Aktywne zadanie | **#35** Z11 — pakiety profilowania (XS) |
| Gałąź | `feature/35-z11-profiling-packages` |
| Etap | 6+7 — skrypt kontroli; kompilacja OK; czeka na ✋ commit |

Zainstalowano: `profile-analyzer` 1.3.4, `memoryprofiler` 1.1.12 (stabilne). Do commita: `.gitignore`, `decyzje.md`, `Assets/StreamingAssets.meta`, `Assets/Plugins/FMOD/Resources/FMODStudioSettings.asset`, `.claude/plans/task-33-fmod-wymiana.md`, `.claude/STATUS.md`, `Packages/manifest.json`, `Packages/packages-lock.json`.

Następne w kolejce: **#26** Assembly Definitions + struktura testów (Z3) · **#25** Plik akcji Input Systemu (Z14) · **#32** `InventoryUI.Toggle` Z14. Pełna kolejka: `/stan`.
Strefy czasowe: brak.
<!-- /CHECKPOINT -->

---

## Dziennik bramek — aktywne zadanie

| Data | Etap | Zdarzenie / decyzja |
|---|---|---|
| 2026-11-28 | 0→XS | Gałąź `feature/35-z11-profiling-packages`; wyjątek Z11: `profile-analyzer` + `memoryprofiler` |

---

## Kolejka

Kolejność = priorytet. Numery z przeglądu zasad (2026-10-25/26). Faza A roadmapy.

| #   | Zadanie                                                                                                                                                                                                        | Ścieżka                   | Zasada       | Uwagi                                                                      |
| --- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------- | ------------ | -------------------------------------------------------------------------- |
| 26  | Assembly Definitions + struktura testów                                                                                                                                                                        | pełny                     | Z3           |                                                                            |
| 25  | Plik akcji Input Systemu (5 plików + mapa `Debug`)                                                                                                                                                             | pełny                     | Z14          | **przed serią pomiarów**; po nim włączyć kontrolę `Input.` w `post-cs.ps1` |
| 32  | `InventoryUI.Toggle` odpytuje `Keyboard.current` bezpośrednio — Z14                                                                                                                                            | refaktor                  | Z14          | znalezione przy #10                                                        |
| 18  | Źródło losowości z seedem i strumieniami                                                                                                                                                                       | pełny                     | Z10.1        | **przed serią pomiarów**; po nim włączyć kontrolę `Random` w `post-cs.ps1` |
| 19  | Metryki obciążenia w CSV + tolerancja                                                                                                                                                                          | pełny                     | Z10.2        | w ramach `GDD-OPT-001`                                                     |
| 20  | Overlay i alokacje `PerformanceMonitor` podczas pomiaru                                                                                                                                                        | bugfix                    | Z10.3        |                                                                            |
| 21  | Metodologia `GDD-OPT-001` (czas klatki, percentyle)                                                                                                                                                            | dokumentacja              | Z10          |                                                                            |
| 24  | Przeniesienie `PlayerAnimator.controller`                                                                                                                                                                      | integracja                | Z12          |                                                                            |
| 16  | Enumy z `GameEvents.cs` do osobnych plików                                                                                                                                                                     | refaktor                  | konwencje §1 |                                                                            |
| 6   | Kodowanie: `GameEvents.cs`, `IDamageable.cs`, `ButtonHoverEffect.cs` → UTF-8 (lista w mapie kodu)                                                                                                              | refaktor                  | konwencje §9 |                                                                            |
| 7   | `?.` na obiektach Unity (`PlayerCombat`, `EnemyAI`, `MinimapMarker`)                                                                                                                                           | refaktor                  | konwencje §4 |                                                                            |
| 30  | `NavMeshModifier` (GUID `1e3fdca…`) brakuje na `Player` i `Female B (1)` — usuń komponenty lub przeinstaluj AI Navigation                                                                                      | bugfix                    | —            | niekrytyczne                                                               |
| 31  | Brak wywołania `SaveSystem.Load()` z GameManager/menu — T3/T5 zadania #4 nieweryfikowalne                                                                                                                      | pełny                     | SAV-002      | wykryte przy testach #4                                                    |
| 13  | Drzewko: aktywne umiejętności w planie?                                                                                                                                                                        | GDD                       | Z7.4         | decyzja projektowa                                                         |
| 17  | Dźwięk w grze — 29 zdarzeń z FMODEvents (gracz 2+7, wrogowie 4, UI 7, muzyka 3, ambient 3, efekty statusu 3); projekt FMOD Studio 2.03.15 w Z:\Ratocalypse (prywatne repo Ratocalypse-Audio); przy 1. zdarzeniu: MasterBanks (wyczyszczone #33) + build banków (hist. ERR_FILE_NOTFOUND) | GDD → pełny | Z9 | obszar roadmapy; **do podziału przed wykonaniem** (podział po spec.) |
| 15  | `FindFirstObjectByType` w `Awake` każdego wroga                                                                                                                                                                | optymalizacja             | —            | kandydat na pierwszy `GDD-OPT`                                             |
| 23  | Git LFS dla scen                                                                                                                                                                                               | decyzja                   | —            |                                                                            |
| 29  | Kontrole automatyczne — reszta: struktura plików (folder vs `struktura-projektu.md`)                                                                                                                           | konfiguracja              | Z11.6        | jakość kodu i UnityEditor — w poprawce 3.1                                 |
| 34  | Brakujące skrypty: `Player Variant.prefab` (po usunięciu `test_HP.cs`, commit 16da113) i `Female B (1)` w scenie (skrypt z paczki Cartoon Heroes) — usuń wyłączone komponenty z prefabu/sceny, nie z paczki  | bugfix                    | Z12          | ostrzeżenie przy każdym Play; niekrytyczne. Odtworzenie: Play mode → konsola |

---

## Aktywne strefy czasowe

| Strefa | Od | Powód |
|---|---|---|
| — | | |

## Działania poza obiegiem

| Data | Co | Na polecenie |
|---|---|---|
| 2026-10-29 | Commit Poprawki 3: agenci, komendy, hooki, CLAUDE.md, narzedzia/ → `setup/poprawka-3` → push `main` `2a9b37d` | autora |
| 2026-11-01 | Commit Poprawki 3.1: kontrole automatyczne → `setup/poprawka-3-1` → scalenie do `main`, wykonany ręcznie | autora |

## Zamknięte (ostatnie 10)

| Data | Zadanie | Commit |
|---|---|---|
| 2026-11-27 | #33 Wymiana FMOD for Unity 2.02.34 → 2.03.15 (dziennik: `.claude/plans/task-33-fmod-wymiana.md`) | 457c893 → merge c14debd → push |
| 2026-11-03 | #27 Migracja starych plików: opisy z `.claude/_archiwum/architecture.md` → `Documentation/` (EventBus → `Architecture/`); assety ze `Scenes/` → `Data/`; folder `Data/Quests/`; pliki HTML/PDF z katalogu głównego (dziennik: `.claude/plans/task-27-migracja-plikow.md`) | 6ea4c31 → merge cffff83 → push |
| 2026-11-03 | #10 Reguła typ → slot z `InventoryUI` do `InventorySystem` (dziennik: `.claude/plans/task-10-typ-slot-rule.md`) | ac0796d → merge d006fd9 → push |
| 2026-11-03 | #12 Skille do ScriptableObject (zachowanie ID) (dziennik: `.claude/plans/task-12-skille-so.md`) | 0086001 → merge 52c7144 → push |
| 2026-11-02 | #8 Literówka „Ratpocalypse” w `CreateAssetMenu` | 23d1e2a → merge 97e73f1 → push |
| 2026-11-02 | #22 AI Navigation 2.0.12 → 2.0.13 w dokumentacji | bez zmian — nieaktualne (wersja tylko w manifest.json) |
| 2026-11-01 | #4 itemId w ItemData; zapis i odtwarzanie ekwipunku po ID (GDD-ITM-001, Z2.2-3) (dziennik: `.claude/plans/task-04-itemid.md`) | `3741ef4` → merge |
| 2026-11-01 | #3 naprawa przepływu OnCheckpointReached/OnGameSaved w SavePoint (Z1) (dziennik: `.claude/plans/task-03-zdarzenia-zapisu.md`) | `c74957a` → merge `496902a` → push |
| 2026-11-01 | #2 limit pancerza TotalArmor ≤ 0,75 (dziennik: `.claude/plans/02-limit-pancerza.md`) | `c4dd82e` → merge `f3b8463` → push |
| 2026-11-01 | #9 null-check GameManager.Instance w PlayerCombat (Z5.5) | `6ac4b3e` → merge `1715bc2` → push |
