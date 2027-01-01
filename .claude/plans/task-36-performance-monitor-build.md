# Plan: #36 — PerformanceMonitor DrawCalls/Batches = -1 w buildzie Development
Rozmiar: S   Skille: brak
Status: zatwierdzony 2026-12-31
Specyfikacje: brak   Ścieżka: bugfix

## Zmiany w kodzie

**Plik:** `Assets/Ratocalypse/Scripts/Core/PerformanceMonitor.cs`

### Faza 1 — diagnostyka (zrealizowana; wynik: decyzja autora 2026-12-31)

W `OnEnable` dodano `LogDiagnostics()` — log dostępnych liczników render.
Metoda tymczasowa — usunąć w kroku 2.7.

### Faza 2 — poprawka (zatwierdzona decyzja autora 2026-12-31)

**Krok 2.1 — usuń stare rekordy drawCalls i batches (błędne nazwy liczników)**

W `OnEnable` usunąć dwie linie:
```
_drawCallsRecorder = ProfilerRecorder.StartNew(ProfilerCategory.Render, "Draw Calls Count");
_batchesRecorder   = ProfilerRecorder.StartNew(ProfilerCategory.Render, "Batches Count");
```
W `OnDisable` usunąć odpowiadające `.Dispose()` dla tych dwóch recorderów.

**Krok 2.2 — dodaj 6 nowych recorderów (pola prywatne + StartNew + Dispose)**

Nowe pola prywatne (zastępują `_drawCallsRecorder` i `_batchesRecorder`):
```csharp
private ProfilerRecorder _stdDrawCallsRecorder;      // "Standard Draw Calls Count"
private ProfilerRecorder _srpDrawCallsRecorder;      // "SRP Batcher Draw Calls Count"
private ProfilerRecorder _brgDrawCallsRecorder;      // "BRG Draw Calls Count"
private ProfilerRecorder _dynamicBatchesRecorder;    // "Dynamic Batches Count"
private ProfilerRecorder _staticBatchesRecorder;     // "Static Batches Count"
private ProfilerRecorder _instancedBatchesRecorder;  // "Instanced Batches Count"
```

W `OnEnable` inicjalizacja (po usunięciu starych):
```csharp
_stdDrawCallsRecorder     = ProfilerRecorder.StartNew(ProfilerCategory.Render, "Standard Draw Calls Count");
_srpDrawCallsRecorder     = ProfilerRecorder.StartNew(ProfilerCategory.Render, "SRP Batcher Draw Calls Count");
_brgDrawCallsRecorder     = ProfilerRecorder.StartNew(ProfilerCategory.Render, "BRG Draw Calls Count");
_dynamicBatchesRecorder   = ProfilerRecorder.StartNew(ProfilerCategory.Render, "Dynamic Batches Count");
_staticBatchesRecorder    = ProfilerRecorder.StartNew(ProfilerCategory.Render, "Static Batches Count");
_instancedBatchesRecorder = ProfilerRecorder.StartNew(ProfilerCategory.Render, "Instanced Batches Count");
```

W `OnDisable` dodać `.Dispose()` dla wszystkich 6.

**Krok 2.3 — zaktualizuj `FrameSample`: drawCalls, batches jako sumy, nowe pole srpDrawCalls**

Struktura (zmiana `drawCalls`, `batches`, nowe pole `srpDrawCalls`):
```csharp
private struct FrameSample
{
    public float timeS;
    public float avgFps;
    public float frameMs;
    public long  drawCalls;      // suma: Standard + SRP + BRG
    public long  srpDrawCalls;   // nowe: tylko SRP Batcher DC (podział Standard/SRP)
    public long  setPassCalls;
    public long  batches;        // suma: Dynamic + Static + Instanced
    public long  triangles;
    public long  gcAllocBytes;
    public long  memAllocMB;
}
```

Pole `srpDrawCalls` jest nowe — struct, nie serialized asset, `[FormerlySerializedAs]` nie wymagane.

**Krok 2.4 — zaktualizuj wypełnienie `FrameSample` w `Update()`**

Pomocnicze lokalne (przed `_samples.Add`):
```csharp
bool stdDCValid  = _stdDrawCallsRecorder.Valid;
bool srpDCValid  = _srpDrawCallsRecorder.Valid;
bool brgDCValid  = _brgDrawCallsRecorder.Valid;
bool dynBValid   = _dynamicBatchesRecorder.Valid;
bool staBValid   = _staticBatchesRecorder.Valid;
bool instBValid  = _instancedBatchesRecorder.Valid;

long drawCalls =
    (!stdDCValid && !srpDCValid && !brgDCValid)
        ? -1L
        : (stdDCValid ? _stdDrawCallsRecorder.LastValue : 0L)
        + (srpDCValid ? _srpDrawCallsRecorder.LastValue : 0L)
        + (brgDCValid ? _brgDrawCallsRecorder.LastValue : 0L);

long srpDrawCalls = srpDCValid ? _srpDrawCallsRecorder.LastValue : -1L;

long batches =
    (!dynBValid && !staBValid && !instBValid)
        ? -1L
        : (dynBValid  ? _dynamicBatchesRecorder.LastValue   : 0L)
        + (staBValid  ? _staticBatchesRecorder.LastValue    : 0L)
        + (instBValid ? _instancedBatchesRecorder.LastValue : 0L);
```

W inicjalizatorze struktury:
```csharp
drawCalls    = drawCalls,
srpDrawCalls = srpDrawCalls,
batches      = batches,
```

Reguła: -1 gdy WSZYSTKIE składniki danej grupy mają `Valid == false` (brak licznika w środowisku); gdy część Valid — suma tylko tych Valid (reszta = 0). Pole `setPassCalls` pozostaje bez zmian.

**Krok 2.5 — zaktualizuj `OnGUI()` (overlay)**

Zastąpić linie z `_drawCallsRecorder` i `_batchesRecorder` tą samą logiką co krok 2.4:
```csharp
bool stdDCValid  = _stdDrawCallsRecorder.Valid;
bool srpDCValid  = _srpDrawCallsRecorder.Valid;
bool brgDCValid  = _brgDrawCallsRecorder.Valid;
bool dynBValid   = _dynamicBatchesRecorder.Valid;
bool staBValid   = _staticBatchesRecorder.Valid;
bool instBValid  = _instancedBatchesRecorder.Valid;

long draws =
    (!stdDCValid && !srpDCValid && !brgDCValid)
        ? -1L
        : (stdDCValid ? _stdDrawCallsRecorder.LastValue : 0L)
        + (srpDCValid ? _srpDrawCallsRecorder.LastValue : 0L)
        + (brgDCValid ? _brgDrawCallsRecorder.LastValue : 0L);

long batches =
    (!dynBValid && !staBValid && !instBValid)
        ? -1L
        : (dynBValid  ? _dynamicBatchesRecorder.LastValue   : 0L)
        + (staBValid  ? _staticBatchesRecorder.LastValue    : 0L)
        + (instBValid ? _instancedBatchesRecorder.LastValue : 0L);
```

Reguła identyczna z krokiem 2.4: -1 gdy wszystkie składniki grupy invalid, inaczej suma Valid.
Zmienne `setPass` i `gc` w `OnGUI` pozostają bez zmian.

**Krok 2.6 — zaktualizuj nagłówek CSV i format w `ExportCSV()`**

Nowy nagłówek (`SRPDrawCalls` jako ostatnia kolumna):
```
Time(s),AvgFPS,FrameTime(ms),DrawCalls,SetPassCalls,Batches,Triangles,GCAlloc(B),Memory(MB),SRPDrawCalls
```

W `sb.AppendLine(string.Format(...))` dodać `s.srpDrawCalls` jako **ostatnią** kolumnę (po `s.memAllocMB`).
Kolejność pól w formacie: `timeS, avgFps, frameMs, drawCalls, setPassCalls, batches, triangles, gcAllocBytes, memAllocMB, srpDrawCalls`.

**Krok 2.7 — usuń `LogDiagnostics()`, dodaj ostrzeżenie o invalid licznikach**

Usunąć całą metodę `LogDiagnostics()` oraz jej wywołanie `LogDiagnostics();` w `OnEnable`.
Usunąć istniejący log `[PerfMonitor] Counters valid: ...` z `OnEnable`.

Po bloku inicjalizacji 6 nowych recorderów w `OnEnable` dodać:
```csharp
var invalidNames = new System.Collections.Generic.List<string>();
if (!_stdDrawCallsRecorder.Valid)     invalidNames.Add("Standard Draw Calls Count");
if (!_srpDrawCallsRecorder.Valid)     invalidNames.Add("SRP Batcher Draw Calls Count");
if (!_brgDrawCallsRecorder.Valid)     invalidNames.Add("BRG Draw Calls Count");
if (!_dynamicBatchesRecorder.Valid)   invalidNames.Add("Dynamic Batches Count");
if (!_staticBatchesRecorder.Valid)    invalidNames.Add("Static Batches Count");
if (!_instancedBatchesRecorder.Valid) invalidNames.Add("Instanced Batches Count");
if (invalidNames.Count > 0)
    Debug.LogWarning("[PerfMonitor] Liczniki niedostępne: " + string.Join(", ", invalidNames));
```

Zasada: lista pusta = nic nie loguj. Bez tagów `[DBG]`.

**Pola serializowane:** `avgWindow` i `visibleOnStart` — nazwy bez zmian, `[FormerlySerializedAs]` nie wymagane.
**Usunięte pola (prywatne, nie serialized):** `_drawCallsRecorder`, `_batchesRecorder` — zastąpione 6 nowymi.
**Nowe pole FrameSample:** `srpDrawCalls` (long) — struct, nie asset, brak potrzeby migracji.

### Punkt 3 — do zweryfikowania przez zwiadowcę (wynik dostarczy Prowadzący)

(zrealizowany — faza 1 dostarczyła dane; plan fazy 2 oparty na zatwierdzonej decyzji)

## Przypadki testowe

**PT-36-1** (build Development — poziom 1, widok w grze)
- Warunek: build Development (Player Settings → Development Build zaznaczone), Windows x64; faza 2 wdrożona
- Co zrobić: uruchom build; wczytaj scenę z PerformanceMonitor; otwórz overlay (sposób aktywacji monitora: sprawdź jak monitor jest aktywowany — klawisz F3 lub inny, zgodnie z `visibleOnStart` lub powiązanym inputem); obserwuj overlay przez kilka sekund
- Oczekiwane: żadna z kolumn DrawCalls, Batches, SRPDrawCalls w overlayku nie wyświetla -1; jeśli jakiś licznik jest niedostępny — `Player.log` zawiera `[PerfMonitor] Liczniki niedostępne: ...` (poziom 2: otwórz `%APPDATA%\..\LocalLow\<CompanyName>\<ProductName>\Player.log`)

**PT-36-2** (Edytor — weryfikacja bazowa, poziom 2, Console)
- Warunek: Play Mode w Edytorze po implementacji fazy 2
- Co zrobić: wczytaj scenę, sprawdź konsolę; naciśnij B → poczekaj 10 s → naciśnij B
- Oczekiwane: brak -1 w kolumnach DrawCalls i Batches w CSV; overlay pokazuje liczby > 0;
  SRPDrawCalls <= DrawCalls

**PT-36-3** (porównanie z Frame Debuggerem — poziom 1, widok w grze/Inspektorze)
- Warunek: Play Mode w Edytorze po implementacji fazy 2; otwórz Window → Analysis → Frame Debugger
- Co zrobić: uruchom grę, sprawdź overlay; jednocześnie otwórz Frame Debugger i porównaj
  "Total draw calls" (lub analogiczną sumę SRP + Standard + BRG) z wartością DrawCalls w overlayku
  tej samej klatki
- Oczekiwane: wartości zgodne w granicach ±2 (jedna klatka różnicy między odczytem recordera
  a snapshootem Frame Debuggera jest akceptowalna)
- Uwaga: Frame Debugger zatrzymuje czas gry — wykonaj porównanie na tej samej zamrożonej klatce

## Ryzyka

- Metoda `ProfilerRecorderHandle.GetDescription` może wymagać `using Unity.Profiling.LowLevel`
  (zależnie od wersji Unity 6000.4) — programista weryfikuje przy kompilacji (dotyczy już fazy 1).
- Nazwa "BRG Draw Calls Count" może nie istnieć w Unity 6000.4 jeśli Batch Renderer Group
  nie jest aktywowane — recorder.Valid == false, składnik sumy = 0 (bezpieczne).
- `Profiler.GetTotalAllocatedMemoryLong()` (overlay, linia ~183) działa zawsze — nie wymaga zmiany.
- Suma składników = -1 gdy wszystkie rekordy grupy invalid; overlay pokaże -1 jako sygnał braku
  licznika (odróżnialne od pomiaru zerowego). Gdy część Valid — suma tylko tych Valid.

## Decyzje techniczne (do wglądu)

- 6 recorderów zamiast 2 — zgodnie z zatwierdzoną decyzją autora (Z10, 2026-12-31).
- Suma = -1 gdy WSZYSTKIE składniki grupy mają Valid == false; gdy część Valid — suma tylko tych Valid (reszta = 0). Decyzja autora 2026-12-31.
- `srpDrawCalls` = -1 gdy `_srpDrawCallsRecorder.Valid == false`, inaczej `LastValue` — podział Standard/SRP per decyzja.
- `LogDiagnostics()` usunięta w kroku 2.7; zastąpiona `Debug.LogWarning` z listą invalid liczników (bez `[DBG]`).
- `SRPDrawCalls` jako ostatnia kolumna CSV — decyzja autora 2026-12-31.
- Nowy nagłówek CSV niekompatybilny wstecz ze starymi plikami — akceptowalne dla narzędzia diagnostycznego.

## Pytania do autora

Brak — faza 2 oparta na zatwierdzonej decyzji autora z 2026-12-31.
