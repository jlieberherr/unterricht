# Unterricht Mathematik

Skripte, Aufgabenblätter und Aufträge für den Mathematikunterricht, gesetzt mit [Typst](https://typst.app).

## Voraussetzungen

- **Typst 0.15.1**: Mit dieser Version sind alle Dokumente getestet. Andere Versionen können das Layout verändern oder die Syntax brechen. Prüfen mit `typst --version`.
- **Schrift Calibri**: Ohne sie setzt Typst eine Ersatzschrift, und Zeilen- und Seitenumbrüche ändern sich.
- **Logo** (optional): `ressourcen/logo.png` ist nicht eingecheckt. Ohne die Datei wird ohne Logo kompiliert.

## Struktur

```
themen/<gebiet>/<thema>/skript/     Lückentext-Skripte
themen/<gebiet>/<thema>/aufgaben/   Aufgabenblätter mit Lang- und Kurzlösungen
themen/<gebiet>/<thema>/auftrag/    Aufträge
vorlagen/                           Templates und gemeinsame Bausteine
ressourcen/                         Logo (nicht eingecheckt)
```

Gebrauch und Parameter der Vorlagen sind jeweils im Kommentarkopf der Datei beschrieben:

- `vorlagen/skript/skript-template_v1.typ` (Skripte, Schüler- und Lehrerversion)
- `vorlagen/aufgaben/aufgaben-template_v1.typ` (Aufgabenblätter)
- `vorlagen/bausteine.typ` (Notation, Koordinatensystem, Lösungselemente)

Kompatible Erweiterungen kommen direkt in die bestehende Vorlage. Eine Änderung, die bestehende Dokumente verändern würde, kommt in eine neue Version (`_v2`).

## PDFs erzeugen

```powershell
.\build.ps1                                   # alle Dokumente unter themen\
.\build.ps1 themen\...\skript-xyz.typ          # nur diese Datei
```

Pro Dokument entstehen zwei PDFs neben der `.typ`-Datei:

| Datei | Aufgabenblatt | Skript |
|---|---|---|
| `name.pdf` | Aufgaben mit Kurzlösungen | Schülerversion |
| `name-loesungen.pdf` | Langlösungen | Lehrerversion |

Die PDFs sind nicht eingecheckt (`.gitignore`). Sie lassen sich jederzeit neu bauen.

## Versionen

Ausgeteilte Stände werden mit einem Tag markiert, zum Beispiel:

```powershell
git tag 2026-27-GYM2
```

So lässt sich später genau das PDF neu bauen, das eine Klasse erhalten hat.

Das Repo enthält die Lösungen und muss deshalb privat bleiben.
