# Kompiliert Typst-Dokumente des Repos zu PDF.
#
#   .\build.ps1                                  alle Dokumente unter themen\
#   .\build.ps1 themen\...\aufgaben-1-xyz.typ    nur diese Datei
#
# Pro Dokument entstehen:
#                        Aufgabenblatt                    Skript
#   name.pdf             Aufgaben + Kurzlösungen          Schülerversion
#   name-loesungen.pdf   nur Langlösungen                 Lehrerversion
#
# Beide Inputs (loesungen, version) werden immer übergeben; jedes Template
# liest nur den eigenen. Weitere Varianten von Hand, z.B.:
#   typst compile --root . datei.typ --input loesungen=nur-beide
# (Modi: keine, kurz, lang, beide, nur-kurz, nur-lang, nur-beide)
#
# Das Logo (ressourcen\logo.png, nicht eingecheckt) wird nur übergeben,
# wenn die Datei vorhanden ist. Die PDFs landen neben den .typ-Dateien.

param(
    [string[]]$Dateien
)

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot

# Ausgabe-Suffix -> Inputs
$varianten = [ordered]@{
    ""           = @("--input", "loesungen=kurz",     "--input", "version=schueler")
    "-loesungen" = @("--input", "loesungen=nur-lang", "--input", "version=lehrer")
}

if (-not $Dateien) {
    $Dateien = Get-ChildItem -Path (Join-Path $root "themen") -Recurse -Filter *.typ |
        ForEach-Object FullName
}

$logo = @()
if (Test-Path (Join-Path $root "ressourcen\logo.png")) {
    $logo = @("--input", "logo=/ressourcen/logo.png")
} else {
    Write-Host "Hinweis: ressourcen\logo.png fehlt - kompiliere ohne Logo."
}

$fehler = 0
foreach ($d in $Dateien) {
    $datei = (Resolve-Path $d).Path
    $basis = [IO.Path]::ChangeExtension($datei, $null).TrimEnd(".")
    foreach ($suffix in $varianten.Keys) {
        $inputs = $varianten[$suffix]
        $pdf = "$basis$suffix.pdf"
        Write-Host "-> $pdf"
        typst compile --root $root @logo @inputs $datei $pdf
        if ($LASTEXITCODE -ne 0) { $fehler++ }
    }
}
if ($fehler -gt 0) { throw "$fehler PDF(s) mit Fehlern." }
