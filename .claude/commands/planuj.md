---
description: Plan techniczny dla aktywnego zadania (etap 2, Architekt)
argument-hint: [ID zadania — domyślnie aktywne]
---
Etap 2 dla: $ARGUMENTS (puste = aktywne zadanie ze STATUS).

1. Warunek: specyfikacja ma status *Zatwierdzona* (ścieżka *refaktor* — wystarczy opis zadania). Jeśli nie — powiedz to i zatrzymaj się.
2. Zleć `architekt`: ID zadania, ID specyfikacji, ścieżka, rozmiar, **ścieżka pliku planu** `.claude/plans/task-<NN>-<nazwa>.md`, **wynik zwiadu z `/spec`** (jeśli był) — żeby nie szukał od nowa.
3. Architekt zapisuje plan sam i zwraca streszczenie. **Nie przepisujesz planu** (ani do pliku, ani do czatu).
4. Otwórz plan autorowi: `Invoke-Item <ścieżka>` (przeglądarka `.md` w Windows). **Bez `Read` planu** — streszczenie masz od architekta.
   Autorowi: streszczenie, „Pytania do autora”, wnioski Z13 (osobno i w całości) + linia „Pełny plan otwarty w osobnym oknie: `<ścieżka>`”.
   Uwagi autora → ten sam `architekt` poprawia plik (`Edit`), nie Ty.
5. ✋ Autor zatwierdza → jeden `Edit` w planie: `Status: do akceptacji` → `Status: zatwierdzony <data>` → STATUS (etap 2 → 3a).
   S: dalej `programista` w tej sesji. **M/L: podział sesji** — punkt kontrolny z „Następny krok” i propozycja `/clear` (styl Prowadzącego); `programista` w nowej sesji.
   Gałąź zadania istnieje od etapu 0.
