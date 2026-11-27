# Kierunek artystyczny UI i ikon — Szkic

*Status: Szkic*
*Sesja: 2026-11-05 — do zatwierdzenia przez autora; przed *Kanon* wymagany adwokat → `Vision/ArtDirection.md`*
*Referencje: `Vision/_ref/` (12 plików)*

---

## Nastrój

Poważne postapokaliptyczne realia z groteską i czarnym humorem — bez zamieniania historii w parodię.
Między mrocznym grimdark a dynamiczną akcją: ciężar i energia jednocześnie.
Delikatny steampunk w estetyce: nie clean Victorian, lecz zardzewiały, sklejony, przeżyty.

**Referencja kluczowa:** Logo `Szczurzy apokaliptyczny emblemat wojownika.png` — czarny, głęboka czerwień, amber; szczur w popękanej zbroi na tle krwawego księżyca. To jest ton całości.

---

## Styl wizualny

### Ruiny miast (szczurzy teren)
Zimna szarość, gruz, żelazo, rdza + wdzierająca się zieleń (natura po 250 latach: mech, bluszcz, korzenie w betonie). Klimat: zapomniane, opuszczone — ale żywe w szczegółach. **Ref:** `post-apocalypse.jpg`.

### Ludzkie osady (poza miastami)
Ciepłe brązy drewna, ziemia, kamień; palisady i mury obronne jak XVII-wieczne obozy warowne. Odradzająca się, bardziej uporządkowana zieleń. Klimat: kruchy spokój, coś zbudowanego z wysiłku.

---

## Paleta

| Rola | Kolor | Gdzie |
|---|---|---|
| Baza | Prawie czarny + ciemna stal | Tła paneli UI, sloty |
| Akcent #1 | Głęboka czerwień | HP, obrażenia, niebezpieczeństwo |
| Akcent #2 | Amber / rdza | Ekwipunek, broń, XP |
| Akcent #3 | Zgaszona zieleń | **Wyłącznie** środowisko (natura); nie w UI |
| Tekst | Off-white / jasna kość | Nigdy czysty biały |

**Zakazy:** neonowe kolory, czyste gradienty synth/cyber, pełna biel.

---

## Czcionka

| Zastosowanie | Styl |
|---|---|
| Nazwy przedmiotów, nagłówki UI, kategorie | Bold military sans-serif z efektem zużycia — jak stencil nadrukowany na metalu |
| Liczby HUD (HP, Stamina, XP, obrażenia) | Czysta, gęsta, czytelna (czytelność > styl) |
| Opisy questów, dialogi, dokumenty zakonu | Opcjonalnie lekki szeryfowy — wyłącznie jako „pisany tekst", nie element HUD |

---

## Ikony

### Styl bazowy: icons3.png
Wszystkie ikony — illustrated, czarne obrysy, lekko szorstki odrys. Styl rusznikarskiego podręcznika z epoki: ręczny, precyzyjny, zużyty.

### Tła według kategorii

| Kategoria | Tło | Styl |
|---|---|---|
| Złom i materiały craftingowe | Ciepły pergamin / ziemia (jak icons3.png) | Illustrated, czarne obrysy |
| Gotowe bronie i przedmioty | Chłodna ciemna stal / łupek | Illustrated, czarne obrysy — to samo wykonanie, inne tło |
| Umiejętności (pasywne) | Ciemne + subtelna faktura | Abstrakcyjna militarna sylwetka: tarcza, miecz, bieg — minimalistyczna |

### Rzadkość (5 poziomów — LOR-030 do LOR-034)

| Poziom | Broń | Kolor obramowania slotu | Tło ikony |
|---|---|---|---|
| Powszechna | Muszkiety i pistolety | Szary / dymny | Pergamin — mocno zużyty |
| Rzadka | Sztucery | Muted niebieski / stal | Pergamin — czystszy |
| Bardzo rzadka | Kapiszonowa | Amber / złoto | Ciemna stal |
| Unikatowa | Odtylcowe | Głęboka czerwień | Ciemna stal — sugestia oprawy |
| Legendarna | Odnowiona przedwojenna | Biały / kość słoniowa | Ciemna stal — z subtelnym efektem „starości" |

---

## Ramki i panele UI

**Styl bazowy:** `Inventory_BC.png` — grube, kamienno-metaliczne ramy slotów; prawie czarne tło; minimalna kolorystyka. Coś solidnego ale zbudowanego z odpadów.

- Ramy: ciemny kamień / przetopiony metal, lekko nierówna faktura — NIE gotycki ornament
- Sloty: kwadratowe, grube obramowanie, brak wypełnienia tła (samo ciemne)
- Panele: ciemne płyty z subtelnym zróżnicowaniem faktury (metal vs. drewno w osadach ludzkich — TBD)

---

## Referencje

| Plik | Co bierzemy |
|---|---|
| `Szczurzy apokaliptyczny emblemat wojownika.png` | Paleta główna (czerń + czerwień + amber), ton, branding |
| `Inventory_BC.png` | Styl paneli UI, ramy slotów, układ ekwipunku |
| `icons3.png` | Styl bazowy wszystkich ikon (illustrated, czarne obrysy, pergamin) |
| `ref1_icons.png` (Mechanicus) | Struktura kategoryzacji, ciemne tło dla ikon bojowych |
| `icons2.png` (renderowane bronie) | Realizm sylwetek broni — broń ma wyglądać jak broń |
| `post-apocalypse.jpg` | Klimat ruin miejskich — ciemność, szkielety drapaczy |
| `Cartoon Heroes` (paczka) | Styl postaci — do weryfikacji spójności (patrz Otwarte pytania) |
| `Modular Industrial Set` (paczka) | Styl środowiska — powiązany z paletą ruin |

---

## Styl postaci

**Cel:** semi-realistyczny — szczegółowy, mroczny, spójny z klimatem logo; nie fotorealistyczny, nie komiksowy.
**Aktualnie:** paczka Cartoon Heroes (tymczasowa; zostaje do czasu wymiany modeli).
**Kierunek zmiany:** modele bliżej klimatu logo `Szczurzy apokaliptyczny emblemat wojownika.png` — zbroja z faktury, zniszczone materiały, proporcje bliższe realistycznym.

---

## Spójność UI

Jeden styl paneli przez całą grę: ciemna stal / kamień, grube ramy, minimalny kolor.
Lokalizacja (ruiny vs. ludzkie osady) wyraża się przez środowisko i oświetlenie, nie przez zmianę stylu UI.

---

## Otwarte (do etapu implementacji)

- Konkretna nazwa fontu (dobór przy implementacji UI).
