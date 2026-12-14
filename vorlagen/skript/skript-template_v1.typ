// =====================================================================
//  Template für Lückentext-Skripte (Schüler- und Lehrerversion)
//  Layout nach den Skripten des Gym Neufeld
// =====================================================================
//
//  Verwendung:
//    #import "/vorlagen/skript/skript-template_v1.typ": *
//    #import "/vorlagen/bausteine.typ": *
//    #show: skript.with(titel: [...], kopf-mitte: [...], kopf-rechts: [GYM2])
//
//  Version wählen:   version: "schueler" | "lehrer"
//  oder beim Kompilieren:   typst compile skript.typ --input version=lehrer
//
//  Bausteine:
//    #luecke[$a^(n+m)$]            Lücke im Fliesstext (Schüler: leer mit Linie)
//    #luecke(min: 4cm)[…]          Lücke mit Mindestbreite
//    #raum[…]                      Lösungsblock (Schüler: gleich grosser leerer Platz)
//    #raum(extra: 2cm)[…]          … mit zusätzlichem Schreibplatz
//    #uebung[…]                    blaue Box (Übung)
//    #uebung-fest[…]               … ohne Seitenumbruch
//    #definition[Titel][…]         grüne Box, darunter «Definition n: Titel»
//    #satz[Titel][…]               rote Box, darunter «Satz n: Titel»
//    #hinweis[…]                   grauer Kasten «Achtung: …»
//    #basis(name, term, xs, f, graph)          Wertetabelle (Lücken) + Graph
//    #winkelfunktion(name, term, f, werte, …)  Tabelle 0°…360° + Graph
//
//  In beiden Versionen sind die Lücken gleich gross: Die Lösung wird in
//  der Schülerversion nur unsichtbar gemacht. Seitenumbrüche sind daher
//  in beiden Versionen identisch.
// =====================================================================

#import "/vorlagen/bausteine.typ": loesungsfarbe, loesungen-sichtbar, zahlfmt, grad, ks

#let farbe-uebung = rgb("#2f6fd0")
#let farbe-definition = rgb("#4f9a3a")
#let farbe-satz = rgb("#c0392b")

// ---------- Lücken ----------
#let luecke(min: 2.2cm, inhalt) = context {
  let lehrer = loesungen-sichtbar.get()
  let breite = calc.max(measure(inhalt).width.to-absolute(), min) + 0.5em
  box(
    width: breite,
    stroke: if lehrer { none } else { (bottom: 0.5pt + luma(140)) },
    outset: (bottom: 2pt),
    align(center, if lehrer { text(fill: loesungsfarbe, inhalt) } else { hide(inhalt) }),
  )
}

#let raum(extra: 0pt, inhalt) = context {
  let lehrer = loesungen-sichtbar.get()
  block(width: 100%, above: 0.6em, below: 0.6em, {
    if lehrer {
      set text(fill: loesungsfarbe)
      inhalt
    } else { hide(inhalt) }
    v(extra)
  })
}

// ---------- Boxen ----------
#let kasten(farbe, inhalt) = block(
  width: 100%, inset: (x: 7pt, y: 7pt), above: 1em, below: 0.4em,
  stroke: 0.9pt + farbe, breakable: true,
  inhalt,
)

#let beschriftung(art, zaehler, titel) = block(above: 0.25em, below: 1.1em, sticky: false,
  text(size: 7pt, weight: "bold", [#art #context zaehler.display(): #titel]))

#let uebung(inhalt) = {
  set enum(numbering: "a)", indent: 0.6em, body-indent: 0.6em, spacing: 1.15em)
  kasten(farbe-uebung, inhalt)
}

// Übung, die nicht über einen Seitenumbruch hinweg getrennt wird
#let uebung-fest(inhalt) = block(breakable: false, width: 100%, uebung(inhalt))

#let def-zaehler = counter("definition")
#let satz-zaehler = counter("satz")

#let definition(titel, inhalt) = {
  def-zaehler.step()
  block(breakable: false, {
    kasten(farbe-definition, inhalt)
    beschriftung([Definition], def-zaehler, titel)
  })
}

#let satz(titel, inhalt) = {
  satz-zaehler.step()
  block(breakable: false, {
    kasten(farbe-satz, inhalt)
    beschriftung([Satz], satz-zaehler, titel)
  })
}

// Grauer Hinweiskasten für typische Fehler
#let hinweis(inhalt) = block(
  width: 100%, inset: 7pt, above: 1em, below: 1em,
  fill: luma(242), radius: 2pt, breakable: false,
  [*Achtung:* #inhalt],
)

// ---------- Wertetabelle + Graph ----------

// Senkrechte Wertetabelle + Koordinatensystem.
// Die Funktionswerte werden aus f berechnet und als Lücke gesetzt.
#let basis(name, term, xs, f, graph, xstellen: 2) = block(breakable: false, width: 100%, {
  text(weight: "bold", name)
  h(0.6em)
  term
  v(-0.2em)
  grid(columns: (auto, auto), column-gutter: 0.2em, align: (horizon, horizon),
    {
      set text(10pt)
      table(columns: 2, align: center + horizon, inset: (x: 3pt, y: 2.4pt),
        [$x$], [$f(x)$],
        ..xs.map(x => (zahlfmt(x, stellen: xstellen), luecke(min: 0.95cm, zahlfmt(f(x))))).flatten(),
      )
    },
    graph,
  )
})

// Winkelfunktionen (Gradmass): waagrechte Tabelle + breites Koordinatensystem.
// werte(x) liefert den Funktionswert oder none (nicht definiert).
#let winkelfunktion(name, term, f, werte, ys: (-1.5, 1.5), ey: 0.8cm, ygitter: 0.5, ybeschr: 1, ..el) = block(breakable: false, width: 100%, {
  text(weight: "bold", name)
  h(0.6em)
  term
  v(0.2em)
  let xs = range(0, 361, step: 30)
  {
    set text(9pt)
    align(center, table(columns: xs.len() + 1, align: center + horizon, inset: (x: 2.5pt, y: 3.5pt),
      [$x$], ..xs.map(grad),
      [$f(x)$], ..xs.map(x => {
        let w = werte(x)
        if w == none { [–] } else { luecke(min: 0.65cm, zahlfmt(w)) }
      }),
    ))
  }
  align(center, ks(x: (-360, 360), y: ys, ex: 0.0195cm, ey: ey,
    xgitter: 30, xbeschr: 90, ygitter: ygitter, ybeschr: ybeschr, xformat: grad, ..el))
})

// ---------- Rahmen ----------
#let skript(
  titel: [],
  kopf-links: [Gym Neufeld],
  kopf-mitte: auto, // auto = Titel
  kopf-rechts: [],
  // Logo nur, wenn beim Kompilieren übergeben (siehe build.ps1):
  //   --input logo=/ressourcen/logo.png
  logo: sys.inputs.at("logo", default: none),
  logo-anker: 0.4305, // Anteil der Logobreite, der in den linken Rand ragt (0 = bündig)
  version: sys.inputs.at("version", default: "schueler"),
  body,
) = {
  assert(version in ("schueler", "lehrer"),
    message: "version muss \"schueler\" oder \"lehrer\" sein")
  loesungen-sichtbar.update(version == "lehrer")
  let kopf-mitte = if kopf-mitte == auto { titel } else { kopf-mitte }

  set document(title: titel)
  set text(lang: "de", region: "ch", font: "Calibri", size: 11pt)
  set par(leading: 0.6em, spacing: 0.9em, justify: false)
  set enum(numbering: "a)")
  set list(marker: [•], indent: 0.6em)
  set heading(numbering: (..n) => {
    let n = n.pos()
    if n.len() == 1 [#n.first().] else { n.map(str).join(".") }
  })
  show heading.where(level: 1): set text(size: 16pt)
  show heading.where(level: 1): set block(above: 1.8em, below: 0.9em)
  show heading.where(level: 2): set text(size: 13pt)
  show heading.where(level: 2): set block(above: 1.4em, below: 0.8em)

  set page(
    paper: "a4",
    margin: (x: 2.5cm, top: 2.5cm, bottom: 2cm),
    header: context {
      set text(size: 10pt)
      if counter(page).get().first() == 1 {
        if logo != none {
          let bild = image(logo, height: 0.55cm)
          box(move(dx: -logo-anker * measure(bild).width, bild))
        }
        h(1fr)
        kopf-rechts
      } else {
        grid(columns: (1fr, auto, 1fr),
          kopf-links, align(center, kopf-mitte), align(right, kopf-rechts))
      }
    },
    footer: context align(center, text(size: 10pt, counter(page).display())),
  )

  // Titel, in der Lehrerversion mit Vermerk
  block(below: 1.2em, {
    text(size: 20pt, weight: "bold", titel)
    if version == "lehrer" {
      h(1fr)
      box(inset: (x: 6pt, y: 3pt), radius: 3pt, fill: loesungsfarbe,
        text(size: 10pt, fill: white, weight: "bold")[Lösungen])
    }
  })
  body
}
