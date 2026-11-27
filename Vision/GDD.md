# GDD — Ratocalypse 2.5

> Esencja gry i kierunek rozwoju. **Bez parametrów liczbowych** — liczby są tylko w `Documentation/` (odwołania przez ID).
> Filary zmienia autor (wpis w `.claude/zasady/decyzje.md`). Roadmapę autor zmienia swobodnie.

---

## Czym jest gra

Izometryczne RPG akcji w stylu Diablo (click-to-move), osadzone w postapokaliptycznym świecie zmutowanych szczurów
(`Vision/Lore.md`). Single player, PC; wersja mobilna dopuszczona w przyszłości.

## Filary designu

1. **Ciężkie tempo akcji.** Hack'n'slash w stylu Diablo — walcz, łup, przeżyj. Każde działanie ma wagę i konsekwencję.
2. **Asymetryczny świat.** Dwie cywilizacje z własną logiką — żadna nie jest czystym złem. Konflikt wynika z interesów, nie ze złej natury.
3. **Nauka zamiast magii.** Każdy element świata ma przyczynę: biologię, chemię, historię. Tajemnica jest do odkrycia, nie do zaakceptowania jako magia.
4. **Powaga z czarnym humorem.** Klimat postapokaliptyczny na serio, groteska jako kontrast — nie parodia.
5. **Loot opowiada historię.** Przedmioty mają kontekst — elaborowana łuska jest cenniejsza niż złoto, bo wiadomo, skąd pochodzi.

## Zakres

| Obszar | Stan | Specyfikacja |
|---|---|---|
| Ruch, unik, kamera | zaimplementowane | `Documentation/Player/` |
| Walka | zaimplementowane | `Documentation/Player/Combat.md` |
| Wrogowie (szczur zwykły) | zaimplementowane | `Documentation/Enemies/` |
| Ekwipunek, przedmioty | zaimplementowane | `Documentation/Systems/Inventory.md`, `Documentation/Assets/Items.md` |
| Doświadczenie, poziomy | zaimplementowane | `Documentation/Systems/XPProgression.md` |
| Drzewko umiejętności (pasywne bonusy) | zaimplementowane | `Documentation/Systems/SkillTree.md` |
| Questy (znajdź przedmiot) | zaimplementowane | `Documentation/Systems/QuestSystem.md` |
| Minimapa, HUD | zaimplementowane | `Documentation/Systems/Minimap.md`, `Documentation/UI/` |
| Zapis gry | zaimplementowane | `Documentation/Systems/SaveSystem.md` |
| System pomiarowy | zaimplementowane | `Documentation/Optimization/` (do uzupełnienia) |
| Dźwięk | brak | — |

## Roadmapa

| Faza | Cel | Stan |
|---|---|---|
| A | Konflikty i nieścisłości z przeglądu zasad (kolejka w `.claude/STATUS.md`) | w toku |
| B | Przegląd zgodności z nowymi wytycznymi (`/audyt`) → nowa porcja zadań | — |
| C | Nowi przeciwnicy — zaczyna się od decyzji o strukturze AI (próg Z8.6) | — |
| D | Umiejętności aktywne — zaczyna się od decyzji o systemie modyfikatorów (próg Z7.4) | — |

## Otwarte pytania projektowe

- Drzewko umiejętności: docelowo zarówno pasywne bonusy, jak i aktywne umiejętności. (rozstrzygnięte 2026-11-05)
- Dźwięk: zakres i moment wprowadzenia (zadanie 17).
