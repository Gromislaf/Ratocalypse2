# punkt-kontrolny.ps1 — nadpisanie punktu kontrolnego w STATUS (+ opcjonalny wiersz dziennika) bez czytania pliku przez Prowadzącego (poprawka 3.6h).
# Uruchamianie z katalogu projektu:
#   pwsh -NoProfile -ExecutionPolicy Bypass -File .claude/narzedzia/punkt-kontrolny.ps1 -Zadanie 36 -Rozmiar S -Etap "3a — kod" -CzekaNa "programista" [-NastepnyKrok "…"] [-Decyzje "…"] [-Uwagi "…"] [-Dziennik "zdarzenie / decyzja"] [-WhatIf]
# Opis zadania bierze z wiersza kolejki (albo -Opis), gałąź z .git/HEAD, plan z .claude/plans/ po numerze (albo -Plan),
# „Następne w kolejce” — 3 pierwsze z kolejki poza aktywnym; linia „Strefy czasowe” zostaje bez zmian.
# Zamknięcie zadania po pushu nadal robi zamknij-zadanie.ps1.
# Kod wyjścia: 0 = zrobione (lub podgląd przy -WhatIf), 1 = błąd (STATUS bez zmian).

param(
    [Parameter(Mandatory)][int]$Zadanie,
    [Parameter(Mandatory)][ValidateSet('XS', 'S', 'M', 'L')][string]$Rozmiar,
    [Parameter(Mandatory)][string]$Etap,
    [Parameter(Mandatory)][string]$CzekaNa,
    [string]$NastepnyKrok = '',
    [string]$Decyzje = '',
    [string]$Uwagi = '',
    [string]$Spec = '',
    [string]$Plan = '',
    [string]$Opis = '',
    [string]$Dziennik = '',
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$projekt = Split-Path (Split-Path $PSScriptRoot)
$plikStatus = Join-Path $projekt '.claude/STATUS.md'
if (-not (Test-Path $plikStatus)) { Write-Output '❌ Brak .claude/STATUS.md'; exit 1 }

$tekst = [System.IO.File]::ReadAllText($plikStatus)
$nl = if ($tekst.Contains("`r`n")) { "`r`n" } else { "`n" }
$W = [System.Collections.Generic.List[string]]::new()
foreach ($x in ($tekst -split "`r?`n")) { $W.Add($x) }

function Naglowek([string]$wzor) {
    for ($i = 0; $i -lt $W.Count; $i++) { if ($W[$i] -match $wzor) { return $i } }
    return -1
}
function Tabela([int]$odNaglowka) {
    $i = $odNaglowka + 1
    while ($i -lt $W.Count -and $W[$i] -notmatch '^\|' -and $W[$i] -notmatch '^## ') { $i++ }
    if ($i -ge $W.Count -or $W[$i] -notmatch '^\|') { return $null }
    $sep = $i + 1
    if ($sep -ge $W.Count -or $W[$sep] -notmatch '^\|\s*-') { return $null }
    $j = $sep + 1
    while ($j -lt $W.Count -and $W[$j] -match '^\|') { $j++ }
    return @{ sep = $sep; od = $sep + 1; do = $j - 1 }
}
function Kolumny([string]$w) { return @(($w.Trim().Trim('|')) -split '\|' | ForEach-Object { $_.Trim() }) }
function Pusty([string]$w) { return ($w -replace '[|\s—-]', '') -eq '' }
function Komorka([string]$t) { return ($t -replace '\r?\n', ' ' -replace '\|', '\|').Trim() }

$iDz = Naglowek '^## Dziennik bramek'
$iKol = Naglowek '^## Kolejka'
$iCp = Naglowek '<!-- CHECKPOINT -->'
$iCpK = Naglowek '<!-- /CHECKPOINT -->'
foreach ($para in @(@('Dziennik bramek', $iDz), @('Kolejka', $iKol), @('<!-- CHECKPOINT -->', $iCp), @('<!-- /CHECKPOINT -->', $iCpK))) {
    if ($para[1] -lt 0) { Write-Output "❌ Nie znaleziono w STATUS: $($para[0])"; exit 1 }
}
if (-not ($iCp -lt $iCpK -and $iCpK -lt $iDz)) { Write-Output '❌ Nieoczekiwana kolejność sekcji w STATUS (punkt kontrolny → dziennik)'; exit 1 }

# --- Opis zadania z kolejki ---
$tKol = Tabela $iKol
if (-not $tKol) { Write-Output '❌ Nie znaleziono tabeli kolejki'; exit 1 }
$iWiersz = -1
for ($i = $tKol.od; $i -le $tKol.do; $i++) { if ($W[$i] -match "^\|\s*#?$Zadanie\s*\|") { $iWiersz = $i; break } }
if (-not $Opis) {
    if ($iWiersz -lt 0) { Write-Output "❌ Zadania #$Zadanie nie ma w kolejce — sprawdź numer albo podaj -Opis (STATUS bez zmian)."; exit 1 }
    $Opis = (Kolumny $W[$iWiersz])[1]
}

# --- Następne w kolejce (bez aktywnego) ---
$nastepne = [System.Collections.Generic.List[string]]::new()
for ($i = $tKol.od; $i -le $tKol.do -and $nastepne.Count -lt 3; $i++) {
    if ($i -eq $iWiersz -or (Pusty $W[$i])) { continue }
    $k = Kolumny $W[$i]
    $meta = @($k[2], $k[3]) | Where-Object { $_ -and $_ -ne '—' }
    $nastepne.Add("**#$($k[0].TrimStart('#'))** $($k[1])" + $(if ($meta) { " ($($meta -join ', '))" } else { '' }))
}

# --- Gałąź, plan, strefy ---
$galaz = ''
$head = Join-Path $projekt '.git/HEAD'
if (Test-Path $head) { $h = (Get-Content $head -Raw).Trim(); if ($h -match '^ref: refs/heads/(.+)$') { $galaz = $Matches[1] } }
if (-not $Plan) {
    $katPlany = Join-Path $projekt '.claude/plans'
    if (Test-Path $katPlany) {
        $p = Get-ChildItem $katPlany -Filter '*.md' | Where-Object { $_.BaseName -match "(^|[^0-9])0*$Zadanie([^0-9]|$)" } | Select-Object -First 1
        if ($p) { $Plan = '.claude/plans/' + $p.Name }
    }
}
$strefy = 'Strefy czasowe: brak.'
for ($i = $iCp; $i -le $iCpK; $i++) { if ($W[$i] -match '^Strefy czasowe:') { $strefy = $W[$i] } }

# --- Nowy punkt kontrolny ---
$cp = [System.Collections.Generic.List[string]]::new()
$cp.AddRange([string[]]@('## Punkt kontrolny', '', '| | |', '|---|---|'))
$cp.Add("| Aktywne zadanie | **#$Zadanie** $(Komorka $Opis) ($Rozmiar) |")
$cp.Add("| Gałąź | ``$galaz`` |")
$cp.Add("| Etap | $(Komorka $Etap) |")
$cp.Add("| Czeka na | $(Komorka $CzekaNa) |")
if ($Plan) { $cp.Add("| Plan | ``$Plan`` |") }
if ($Spec) { $cp.Add("| Specyfikacja | $(Komorka $Spec) |") }
if ($NastepnyKrok) { $cp.Add("| Następny krok | $(Komorka $NastepnyKrok) |") }
if ($Decyzje) { $cp.Add("| Decyzje autora | $(Komorka $Decyzje) |") }
$cp.Add('')
if ($Uwagi) { $cp.Add($Uwagi.Trim()); $cp.Add('') }
$cp.Add("Następne w kolejce: $($nastepne -join ' · '). Pełna kolejka: ``/stan``.")
$cp.Add($strefy)

# --- Wiersz dziennika ---
$data = Get-Date -Format 'yyyy-MM-dd'
$wierszDz = ''
$tDz = Tabela $iDz
if ($Dziennik) {
    if (-not $tDz) { Write-Output '❌ Nie znaleziono tabeli dziennika bramek'; exit 1 }
    $wierszDz = "| $data | $(Komorka $Etap) | $(Komorka $Dziennik) |"
}

if ($WhatIf) {
    Write-Output '# Podgląd (bez zapisu)'
    $cp | ForEach-Object { Write-Output $_ }
    if ($wierszDz) { Write-Output ''; Write-Output "Dziennik + $wierszDz" }
    exit 0
}

# od dołu do góry: najpierw dziennik (niżej w pliku), potem punkt kontrolny
if ($wierszDz) {
    $poz = $tDz.do + 1
    while ($poz -gt $tDz.od -and (Pusty $W[$poz - 1])) { $poz-- }   # pomija puste wiersze-wypełniacze na końcu tabeli
    $W.Insert($poz, $wierszDz)
}
$W.RemoveRange($iCp + 1, $iCpK - $iCp - 1)
$W.InsertRange($iCp + 1, [string[]]$cp)

[System.IO.File]::WriteAllText($plikStatus, ($W -join $nl), [System.Text.UTF8Encoding]::new($false))
Write-Output "# Punkt kontrolny: #$Zadanie ($Rozmiar) — $Etap"
Write-Output "- czeka na: $CzekaNa"
if ($wierszDz) { Write-Output "- dziennik: $wierszDz" }
Write-Output "- gałąź: $galaz$(if ($Plan) { "; plan: $Plan" })"
exit 0
