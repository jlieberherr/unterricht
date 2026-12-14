#import "/vorlagen/skript/skript-template_v1.typ": *
#import "/vorlagen/bausteine.typ": *

#show: skript.with(
  titel: [Auftrag: Die Basisfunktionen],
  kopf-mitte: [Basisfunktionen],
  kopf-rechts: [GYM2],
)

// ---------------------------------------------------------------------
//  Wertetabellen
//  Einträge sind x-Werte oder (x, frei)-Paare. Freie Felder bleiben in der
//  Schülerversion leer und werden in der Lehrerversion rot ausgefüllt.
// ---------------------------------------------------------------------
#let kopf-breite = 1.4cm
#let spalten-breite = 1.12cm
#let max-spalten = 12

#let frei-zelle(w) = context if loesungen-sichtbar.get() { text(fill: loesungsfarbe, w) }

// Eine Tabelle (bei vielen Einträgen auf mehrere gleich lange Zeilen verteilt).
// fns: Liste von (Name, Funktion); mehrere Funktionen ergeben mehrere Zeilen.
// Liefert eine Funktion none, ist sie dort nicht definiert («–»).
#let tabelle-multi(fns, eintraege, xstellen: 3, xformat: none, inset-y: 3.8pt) = {
  let eintraege = eintraege.map(e => if type(e) == array { e } else { (e, false) })
  let zeilen = calc.ceil(eintraege.len() / max-spalten)
  let pro-zeile = calc.ceil(eintraege.len() / zeilen)
  let xtext(x) = if xformat != none { xformat(x) } else { zahlfmt(x, stellen: xstellen) }
  set text(size: 9pt)
  for teil in eintraege.chunks(pro-zeile) {
    table(
      columns: (kopf-breite,) + (spalten-breite,) * teil.len(),
      align: center + horizon, inset: (x: 2pt, y: inset-y),
      fill: (x, y) => if x == 0 { luma(235) },
      [$x$], ..teil.map(((x, _)) => if x == none [] else { xtext(x) }),
      ..fns.map(((fname, f)) => (
        [$#fname (x)$], ..teil.map(((x, frei)) => {
          if x == none { return [] }
          let v = f(x)
          let w = if v == none [–] else { zahlfmt(v) }
          if frei { frei-zelle(w) } else { w }
        }),
      )).flatten(),
    )
  }
}
#let tabelle(fname, f, eintraege, ..args) = tabelle-multi(((fname, f),), eintraege, ..args)

// Gegebene Werte für xs, darunter (spaltengenau) Zeilen mit freien Feldern
// für die x-Werte, die die Abbildungen liefern (z.B. x => -x). Werte, die
// schon weiter oben vorkommen, werden nicht wiederholt.
// sortiert: true ordnet die neuen x-Werte jeder Zeile aufsteigend.
#let abgeleitete-tabellen-multi(fns, xs, abbildungen, xformat: none, inset-y: 3.8pt, sortiert: false) = {
  tabelle-multi(fns, xs, xformat: xformat, inset-y: inset-y)
  let gesehen = xs
  for abb in abbildungen {
    let zeile = ()
    let neue = xs.map(abb)
    if sortiert { neue = neue.sorted() }
    for neu in neue {
      if neu in gesehen { zeile.push((none, false)) } else { gesehen.push(neu); zeile.push((neu, true)) }
    }
    v(-0.5em)
    tabelle-multi(fns, zeile, xformat: xformat, inset-y: inset-y)
  }
}
#let abgeleitete-tabellen(fname, f, xs, abbildungen, xformat: none) = abgeleitete-tabellen-multi(
  ((fname, f),), xs, abbildungen, xformat: xformat)

// Gerade oder ungerade Funktion: negative x frei
#let symmetrie-tabellen(fname, f, xs) = abgeleitete-tabellen(fname, f, xs, (x => -x,))

#let funktion(name, def, tabellen) = block(breakable: false, above: 0.9em, below: 0.4em, {
  grid(columns: (4.6cm, auto), align: horizon, strong(name), def)
  v(0.1em)
  tabellen
})

#let koordinatensystem(nr, inhalt) = block(breakable: false, sticky: true, above: 1.3em, below: 0.2em,
  text(weight: "bold", size: 12pt)[Koordinatensystem #nr: #inhalt])

#let frage(text, loesung, extra: 0.8cm) = block(breakable: false, above: 0.9em, {
  text
  raum(extra: extra, loesung)
})

// ---------------------------------------------------------------------
//  Koordinatensysteme zum Zeichnen (am Ende des Dokuments)
//  In der Lehrerversion erscheinen die Graphen (loesung: true) in Rot.
// ---------------------------------------------------------------------

// Ganzseitig: Einheit 2 cm auf beiden Achsen, feines Gitter alle 0.1 (2 mm)
#let zeichenblatt(nr, titel, ..graphen) = {
  pagebreak(weak: true)
  // Funktionen rechtsbündig, damit die Mitte (y-Achse) frei bleibt
  grid(columns: (1fr, auto), strong[Koordinatensystem #nr], titel)
  v(-0.6em)
  // etwas in die Seitenränder ragen lassen, damit 16 cm Breite Platz haben
  pad(left: -0.75cm, right: -0.6cm, ks(
    x: (-4, 4), y: (-6, 6), ex: 2cm, feingitter: 0.1,
    ..graphen,
  ))
}

// Für Winkelfunktionen: x von 0° bis 360° (16 cm), feines Gitter alle
// 5° bzw. alle fy Einheiten
#let winkel-ks(nr, titel, y: (-1, 1), ey: 4cm, fy: 0.05, ybeschr: 0.5, ..graphen) = {
  // Funktionen rechtsbündig, damit die Mitte (y-Achse) frei bleibt
  grid(columns: (1fr, auto), strong[Koordinatensystem #nr], titel)
  v(-0.6em)
  pad(left: -0.75cm, right: -0.6cm, ks(
    x: (0, 360), y: y, ex: 16cm / 360, ey: ey,
    xgitter: 30, xbeschr: 30, xformat: grad,
    ygitter: ybeschr, ybeschr: ybeschr,
    feingitter: (5, fy),
    ..graphen,
  ))
}

#let sin-g(x) = calc.sin(x * 1deg)
#let cos-g(x) = calc.cos(x * 1deg)
#let tan-g(x) = calc.tan(x * 1deg)
// für die Tabelle: bei 90° + k·180° nicht definiert
#let tan-t(x) = if calc.rem-euclid(x - 90, 180) == 0 { none } else { tan-g(x) }

// =====================================================================
//  Aufbau als Broschüre (2 A3-Bögen, 8 Seiten):
//    S. 1 Auftrag | S. 2/3, 4/5, 6/7: links Tabellen, rechts Koordinatensystem
//    S. 8 Winkelfunktionen (Tabellen und Koordinatensysteme auf einer Seite)
// =====================================================================

#uebung[
  *Auftrag:* Zeichnen Sie die Graphen der Basisfunktionen möglichst genau in die vorgegebenen Koordinatensysteme. Die Wertetabellen stehen jeweils auf der linken Seite, das zugehörige Koordinatensystem gleich daneben auf der rechten Seite. Die Winkelfunktionen finden Sie zusammen auf der letzten Seite.

  - In den Koordinatensystemen 1 bis 3 entspricht eine Einheit auf beiden Achsen 2 cm. Ein kleines Gitterkästchen ist $0.1$ Einheiten breit und hoch.
  - Bei den Winkelfunktionen (Koordinatensysteme 4 und 5) ist die $x$-Achse in Grad eingeteilt. Ein kleines Gitterkästchen ist $5°$ breit.
  - Die Funktionswerte sind auf zwei Dezimalstellen gerundet. Es sind nur $x$-Werte angegeben, deren Funktionswert im Koordinatensystem Platz hat.
  - *Leere Felder* füllen Sie selbst aus, und zwar *ohne Rechnen*: Überlegen Sie, wie sie mit den bereits gegebenen Werten zusammenhängen.
  - Tragen Sie die Punkte ein und verbinden Sie sie zu einer Kurve. Achten Sie darauf, wo der Graph glatt verläuft und wo er eine Lücke hat. Die Graphen der Winkelfunktionen setzen Sie über den ganzen Bereich von $0°$ bis $360°$ fort.
  - Zeichnen Sie jeden Graphen in einer eigenen Farbe und beschriften Sie ihn mit seinem Funktionsterm.
]

#v(0.6em)
#text(weight: "bold", size: 12pt)[Übersicht]
#v(0.2em)
#table(columns: (auto, 1fr, auto), inset: 5pt, stroke: 0.4pt + luma(160),
  fill: (x, y) => if y == 0 { luma(235) },
  [*Seiten*], [*Funktionen*], [*Koordinatensystem*],
  [2 und 3], [$f_1(x) = x$, #h(0.3em) $f_2(x) = x^2$, #h(0.3em) $f_3(x) = sqrt(x)$], [1],
  [4 und 5], [$f_4(x) = x^3$, #h(0.3em) $f_5(x) = 1/x$, #h(0.3em) $f_6(x) = 1/x^2$], [2],
  [6 und 7], [$f_7(x) = 2^x$, #h(0.3em) $f_8(x) = log_2(x)$], [3],
  [8], [$f_9(x) = sin(x)$, #h(0.3em) $f_10(x) = cos(x)$, #h(0.3em) $f_11(x) = tan(x)$], [4 und 5],
)

// =====================================================================
#pagebreak()
#koordinatensystem(1)[Identität, Quadrat- und Wurzelfunktion]
// =====================================================================

#funktion([Identität], fdef($x$, f: $f_1$, d: $RR$, w: $RR$),
  symmetrie-tabellen($f_1$, x => x, (0, 1, 2, 3, 4)))

#funktion([Quadratfunktion], fdef($x^2$, f: $f_2$, d: $RR$, w: $RR$),
  symmetrie-tabellen($f_2$, x => x * x,
    (0, 0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2, 2.25, 2.4)))

#funktion([Wurzelfunktion], fdef($sqrt(x)$, f: $f_3$, d: $RR^(>= 0)$, w: $RR$),
  tabelle($f_3$, x => calc.sqrt(x), (0, 0.05, 0.1, 0.25, 0.5, 1, 1.5, 2, 3, 4)))

#frage[Vergleichen Sie den Graphen von $f_3$ mit dem Graphen von $f_2$ für $x >= 0$. Welche Rolle spielt dabei der Graph von $f_1$?][Die beiden Graphen liegen spiegelbildlich zum Graphen von $f_1$, also zur Geraden $y = x$: In den Wertetabellen sind $x$ und $y$ vertauscht. Die Wurzel macht das Quadrieren (für $x >= 0$) rückgängig.]

#zeichenblatt(1, [$f_1(x) = x$, #h(0.4em) $f_2(x) = x^2$, #h(0.4em) $f_3(x) = sqrt(x)$],
  fkt(x => x, loesung: true),
  fkt(x => x * x, loesung: true),
  fkt(x => calc.sqrt(x), von: 0, n: 800, loesung: true),
)

// =====================================================================
#pagebreak()
#koordinatensystem(2)[Kubik- und Kehrwertfunktionen]
// =====================================================================

#funktion([Kubikfunktion], fdef($x^3$, f: $f_4$, d: $RR$, w: $RR$),
  symmetrie-tabellen($f_4$, x => x * x * x,
    (0, 0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.6, 1.7, 1.8)))

#funktion([Kehrwertfunktion], fdef($1/x$, f: $f_5$, d: $RR without {0}$, w: $RR$),
  symmetrie-tabellen($f_5$, x => 1 / x,
    (0.17, 0.2, 0.25, 0.3, 0.4, 0.5, 0.75, 1, 1.5, 2, 3, 4)))

#funktion([Kehrwert des Quadrats], fdef($1/x^2$, f: $f_6$, d: $RR without {0}$, w: $RR$),
  symmetrie-tabellen($f_6$, x => 1 / (x * x),
    (0.42, 0.5, 0.6, 0.75, 1, 1.25, 1.5, 2, 3, 4)))

#frage[Welche der drei Graphen sind achsensymmetrisch zur $y$-Achse, welche punktsymmetrisch zum Ursprung? Woran erkennt man das in den Wertetabellen?][$f_6$ ist achsensymmetrisch zur $y$-Achse: $f_6(-x) = f_6(x)$. \ $f_4$ und $f_5$ sind punktsymmetrisch zum Ursprung: $f(-x) = -f(x)$, die Funktionswerte wechseln nur das Vorzeichen.]

#zeichenblatt(2, [$f_4(x) = x^3$, #h(0.4em) $f_5(x) = 1/x$, #h(0.4em) $f_6(x) = 1/x^2$],
  fkt(x => x * x * x, loesung: true),
  fkt(x => 1 / x, von: -4, bis: -0.01, n: 800, loesung: true),
  fkt(x => 1 / x, von: 0.01, bis: 4, n: 800, loesung: true),
  fkt(x => 1 / (x * x), von: -4, bis: -0.05, n: 800, loesung: true),
  fkt(x => 1 / (x * x), von: 0.05, bis: 4, n: 800, loesung: true),
)

// =====================================================================
#pagebreak()
#koordinatensystem(3)[Exponential- und Logarithmusfunktion]
// =====================================================================

#funktion([Exponentialfunktion], fdef($2^x$, f: $f_7$, d: $RR$, w: $RR$),
  tabelle($f_7$, x => calc.pow(2, x),
    (-4, -3, -2, -1.5, -1, -0.5, 0, 0.5, 1, 1.5, 2, 2.25, 2.5)))

// x-Werte von f8 = Funktionswerte von f7 (gerundet); deren Logarithmus
// ergibt sich durch Vertauschen von x und y und bleibt frei.
#funktion([Logarithmusfunktion], fdef($log_2(x)$, f: $f_8$, d: $RR^(> 0)$, w: $RR$), {
  let aus-f7 = (-4, -3, -2, -1.5, -1, -0.5, 0, 0.5, 1, 1.5, 2).map(k => (calc.pow(2, k), true))
  let eintraege = (aus-f7 + ((0.1, false), (3, false))).sorted(key: e => e.at(0))
  tabelle($f_8$, x => calc.log(x, base: 2), eintraege, xstellen: 2)
  text(size: 9pt)[_Tipp:_ Vergleichen Sie mit der Wertetabelle von $f_7$.]
})

#frage(extra: 0.3cm)[Zeichnen Sie im Koordinatensystem 3 zusätzlich die Gerade $y = x$ gestrichelt ein. Was fällt Ihnen auf?][Die Graphen von $f_7$ und $f_8$ liegen spiegelbildlich zur Geraden $y = x$: Vertauscht man in der Wertetabelle von $f_7$ die Zeilen $x$ und $y$, erhält man die Wertetabelle von $f_8$. Der Logarithmus macht das Potenzieren rückgängig.]

#zeichenblatt(3, [$f_7(x) = 2^x$, #h(0.4em) $f_8(x) = log_2(x)$, #h(0.4em) Gerade $y = x$],
  fkt(x => calc.pow(2, x), loesung: true),
  fkt(x => calc.log(x, base: 2), von: 0.001, bis: 4, n: 2000, loesung: true),
  linienzug((-4, -4), (4, 4), gestrichelt: true, loesung: true),
)

// =====================================================================
#pagebreak()
#text(weight: "bold", size: 12pt)[Koordinatensysteme 4 und 5: Winkelfunktionen (Gradmass)]
// =====================================================================

// Gegeben: 1. Quadrant (0° bis 90°). Darunter je Quadrant eine Zeile mit
// aufsteigenden x-Werten (frei): 90°–180°, 180°–270°, 270°–360°.
#let quadranten = (x => 180 - x, x => 180 + x, x => 360 - x)

#v(0.2em)
#grid(columns: (auto, auto, auto), column-gutter: 1.2em, align: horizon,
  fdef($sin(x)$, f: $f_9$, d: $RR$, w: $RR$),
  fdef($cos(x)$, f: $f_10$, d: $RR$, w: $RR$),
  fdef($tan(x)$, f: $f_11$, d: $RR without {90° + k dot 180° sep k in ZZ}$, w: $RR$),
)
#v(0.1em)
#abgeleitete-tabellen-multi(
  (($f_9$, sin-g), ($f_10$, cos-g)),
  (0, 15, 30, 45, 60, 75, 90),
  quadranten, sortiert: true, xformat: grad, inset-y: 2.1pt)

#v(0.1em)
#abgeleitete-tabellen-multi(
  (($f_11$, tan-t),),
  (0, 15, 30, 45, 60, 65, 70, 75, 80, 90),
  quadranten, sortiert: true, xformat: grad, inset-y: 2.1pt)

#v(0.3em)
#winkel-ks(4, [$f_9(x) = sin(x)$, #h(0.4em) $f_10(x) = cos(x)$], y: (-1.25, 1.25), ey: 1.8cm, fy: 0.1, ybeschr: 0.5,
  fkt(sin-g, n: 1000, loesung: true),
  fkt(cos-g, n: 1000, loesung: true),
)
#v(0.2em)
#winkel-ks(5, [$f_11(x) = tan(x)$], y: (-6, 6), ey: 0.6cm, fy: 0.25, ybeschr: 1,
  fkt(tan-g, von: 0, bis: 89.9, n: 500, loesung: true),
  fkt(tan-g, von: 90.1, bis: 269.9, n: 1000, loesung: true),
  fkt(tan-g, von: 270.1, bis: 360, n: 500, loesung: true),
  ..(90, 270).map(a => linienzug((a, -6), (a, 6), gestrichelt: true, loesung: true)),
)
