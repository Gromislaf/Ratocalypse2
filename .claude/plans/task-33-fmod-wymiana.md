# Plan: #33 Wymiana FMOD for Unity 2.02.34 → 2.03.15

Rozmiar: S | Gałąź: `feature/33-fmod-wymiana` | Zasady: Z11, Z12

## Kroki

| # | Krok | Zakres | Status |
|---|---|---|---|
| 1 | Import `fmodstudio20315.unitypackage` na istniejący `Assets/Plugins/FMOD/` | Assets/Plugins/FMOD/** | ✓ |
| 2 | Setup Wizard (3 kroki, aktualizacja bibliotek natywnych) | FMODStudioSettings.asset | ✓ |
| 3 | Kompilacja — 0 błędów; Play — brak ERR_VERSION; fmod.cs: 0x00020315 | — | ✓ |
| 4 | Aktualizacja wersji w dokumentacji | Documentation/Assets/Audio.md | kronikarz |
| 5 | Commit | — | — |

## FMODStudioSettings.asset — przegląd (krok 2)

- Ścieżki `../Ratocalypse/`: bez zmian ✓
- MasterBanks wyczyszczone (było „Master") — niezweryfikowane; Play bez ERR_VERSION potwierdza tylko zgodność wersji. Do sprawdzenia przy pierwszym zdarzeniu w zadaniu z udźwiękowieniem (jeśli bank Master się nie ładuje → FMOD → Refresh Banks)
- HideSetupWizard 0: kosmetyczne, nie blokuje

## Ryzyko

Unity 6000.4 nie jest na liście oficjalnie testowanych wersji FMOD 2.03 (testowane: 6.0 LTS, 6.3 LTS, 6.5).

## Pliki z commita

Wydawca dostaje pełną listę z `git status --porcelain -uall` (są nowe foldery: Haptics, quest).
Uwzględnić: `Assets/Plugins/FMOD/**`, `.claude/STATUS.md`, `.claude/plans/task-33-fmod-wymiana.md`, `Documentation/Assets/Audio.md`.
Pominąć: czcionki TMP (`Assets/Ratocalypse/UI/Fonts/…`, `Assets/TextMesh Pro/…`)

Wyjątki skryptu kontroli (Z12 — zewnętrzna paczka):
- `Assets/Plugins/FMOD/platforms/mac/lib/fmod_haptics.bundle/Contents/*` — pliki wewnątrz `.bundle` macOS; Unity zarządza bundle jako jeden asset (`.meta` na poziomie bundle, nie wewnątrz)
- `Assets/Plugins/FMOD/src/fmod_dsp.cs` — zmiana pól to zmiany w bindowaniach C API FMOD (nie `[SerializeField]`); pola DSP nie są serializowane w scenach/prefabach projektu.

## Przypadki testowe

Poziom 1 (widać w grze): Play mode → brak ERR_VERSION, brak błędów FMOD ✓ (zweryfikowane przez autora przed commitem)
