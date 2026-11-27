# Kierunek artystyczny

> Uzupełnione w sesji `/wizja` 2026-11-05. Zmiany — tylko po zatwierdzeniu autora (historia na dole).

## Nastrój

Poważne postapokaliptyczne realia z groteską i czarnym humorem — bez zamieniania historii w parodię.
Między mrocznym grimdark (klimat Diablo) a dynamiczną akcją (tempo Torchlight): ciężar i energia jednocześnie.
Delikatny steampunk w estetyce: nie clean Victorian, lecz zardzewiały, sklejony, przeżyty.

**Referencja kluczowa:** `Vision/_ref/Szczurzy apokaliptyczny emblemat wojownika.png` — czarny, głęboka czerwień, amber; szczur w popękanej zbroi na tle krwawego księżyca. To jest ton całości.

## Styl wizualny

**Ruiny miast (szczurzy teren):** Zimna szarość, gruz, żelazo, rdza + wdzierająca się zieleń (natura po 250 latach: mech, bluszcz, korzenie w betonie). Klimat: zapomniane, opuszczone — ale żywe w szczegółach. Ref: `Vision/_ref/post-apocalypse.jpg`.

**Ludzkie osady:** Ciepłe brązy drewna, ziemia, kamień; palisady i mury obronne jak XVII-wieczne obozy warowne. Odradzająca się, bardziej uporządkowana zieleń. Klimat: kruchy spokój, coś zbudowanego z wysiłku.

**Postacie:** Cel docelowy — semi-realistyczne: szczegółowe, spójne z klimatem logo, nie fotorealistyczne, nie komiksowe. Paczka Cartoon Heroes tymczasowa do zastąpienia.

## Paleta

| Rola | Kolor | Gdzie |
|---|---|---|
| Baza | Prawie czarny + ciemna stal | Tła paneli UI, sloty |
| HP | Głęboka czerwień | Pasek HP, obrażenia, niebezpieczeństwo |
| Stamina | Zimna stal / chłodny błękit | Pasek Staminy |
| XP / Ekwipunek | Amber / rdza | Pasek XP, ikony broni i przedmiotów |
| Środowisko | Zgaszona zieleń | Wyłącznie środowisko (natura w ruinach); nigdy w UI |
| Tekst | Off-white / jasna kość | Nigdy czysty biały |

**Zakazy:** neonowe kolory, czyste gradienty synth/cyber, pełna biel.

## Zasady (pasuje / nie pasuje)

**Pasuje:**
- Rdza, gruz, drewno, przetopiony metal
- Zbroja z faktury i śladami użytkowania
- Styl rusznikarskiego podręcznika z epoki jako metafora ikon — ręczny, precyzyjny, zużyty
- Delikatny steampunk (zębatki, zawory, parowe mechanizmy — zardzewiałe)
- Czarny humor ukryty w szczegółach (szczur ze smartfonem jako relikwią)

**Nie pasuje:**
- Neonowe kolory, świecące augmentacje, cyfrowe holograficzne panele UI
- Gotycka ornamentyka religijna w ikonach ekwipunku
- Czyste, nowe powierzchnie — wszystko ma historię
- Postacie komiksowe lub anime proporcje

## UI

### Czcionka

| Zastosowanie | Styl |
|---|---|
| Nazwy przedmiotów, nagłówki UI, kategorie | Bold military sans-serif z efektem zużycia — jak stencil nadrukowany na metalu |
| Liczby HUD (HP, Stamina, XP, obrażenia) | Czysta, gęsta, czytelna (czytelność przed stylem) |
| Opisy questów, dialogi, dokumenty zakonu | Opcjonalnie lekki szeryfowy — wyłącznie jako „pisany tekst", nie element HUD |

Konkretna nazwa fontu — do wskazania przy implementacji UI.

### Ikony — styl bazowy

Wszystkie ikony: illustrated, czarne obrysy, lekko szorstki odrys. Ref: `Vision/_ref/icons3.png`.
Postacie semi-realistyczne + ikony w stylu ilustrowanym — świadoma decyzja stylistyczna.

### Ikony — tła według kategorii

| Kategoria | Tło ikony | Uwaga |
|---|---|---|
| Złom i materiały craftingowe | Ciepły pergamin / ziemia | Jak icons3.png |
| Gotowe bronie i przedmioty | Chłodna ciemna stal | Ten sam styl ilustrowany, inne tło |
| Umiejętności pasywne | Ciemne + subtelna faktura | Symbol statyczny: obiekt lub cecha |
| Umiejętności aktywne | Ciemne + subtelna faktura | Symbol akcji lub efektu |

### Ikony — rzadkość (5 poziomów)

Zasada: kolor obramowania slotu + subtelna zmiana faktury tła ikony.

| Poziom | Typ broni (LOR-030–034) | Kolor obramowania | Tło ikony |
|---|---|---|---|
| Powszechna | Muszkiety i pistolety skałkowe | Szary / dymny | Pergamin — zużyty |
| Rzadka | Gwintowane sztucery skałkowe | Muted niebieski / stal | Pergamin — czystszy |
| Bardzo rzadka | Broń kapiszonowa | Amber / złoto | Ciemna stal |
| Unikatowa | Ręczne konstrukcje odtylcowe | Głęboka czerwień | Ciemna stal |
| Legendarna | Odnowiona broń przedwojenna | Biały / kość słoniowa | Ciemna stal — przechowywana i użytkowana, nie nowa ani antyczna |

### Panele i ramy

Styl bazowy: `Vision/_ref/Inventory_BC.png` — grube kamienno-metaliczne ramy, prawie czarne tło, minimalna kolorystyka.
Jeden spójny styl UI przez całą grę. Różnica między ruinami a ludzkimi osadami wyraża się przez środowisko i oświetlenie, nie przez zmianę stylu interfejsu.

## Referencje

| Plik | Co bierzemy |
|---|---|
| `Vision/_ref/Szczurzy apokaliptyczny emblemat wojownika.png` | Paleta główna (czerń + czerwień + amber), ton, branding |
| `Vision/_ref/Inventory_BC.png` | Styl paneli UI, ramy slotów, układ ekwipunku |
| `Vision/_ref/icons3.png` | Styl bazowy wszystkich ikon (illustrated, czarne obrysy, pergamin) |
| `Vision/_ref/ref1_icons.png` | Mechanicus — struktura kategoryzacji, ciemne tło dla ikon bojowych |
| `Vision/_ref/icons2.png` | Realizm sylwetek broni — broń ma wyglądać jak broń |
| `Vision/_ref/post-apocalypse.jpg` | Klimat ruin miejskich |
| Cartoon Heroes (paczka w projekcie) | Postacie tymczasowe — do zastąpienia semi-realistycznymi modelami |
| Modular Industrial Set (paczka w projekcie) | Styl środowiska — spójny z paletą ruin |

## Historia zmian

| Data | Zmiana | Powód |
|---|---|---|
| 2026-11-05 | Pierwsza wersja kanonu | Sesja /wizja — kierunek artystyczny UI i ikon |
