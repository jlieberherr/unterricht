// =====================================================================
//  Gemeinsame Mathematik-Bausteine für Aufgabenblätter und Skripte
//  (ohne externe Pakete)
// =====================================================================
//
//  Notation
//    sep              Trennstrich in Punkten und Mengen:  $P(4 sep -1)$, ${x sep x > 0}$
//    DD, WW           Definitionsmenge 𝔻, Wertemenge 𝕎
//    #fdef($x^2$, d: $RR$, w: $RR$)   f: { D → W, x ↦ f(x) }
//    #zahlfmt(v, stellen: 2)          gerundete Zahl mit echtem Minus
//    #grad(v)                         Winkel im Gradmass, z.B. 90°
//
//  Koordinatensystem
//    #ks(x: (-4, 5), y: (-4, 5), ex: 0.5cm,
//      fkt(x => x * x, von: -2, bis: 2),
//      kurve(t => (calc.cos(t), calc.sin(t)), 0, 2 * calc.pi),
//      linienzug((0, 0), (1, 2), gestrichelt: true),
//      pkt(1, 2, name: $P$), pkt(3, 2, offen: true),
//      txt(2, 3)[Text],
//    )
//    ks-Parameter: ex, ey (Einheitslängen), xgitter, ygitter (Gitterabstand),
//    xbeschr, ybeschr (Beschriftungsabstand), xname, yname, xformat,
//    feingitter (zusätzliches feines Gitter, z.B. 0.1 → «Millimeterpapier»;
//    oder (dx, dy) für verschiedene Abstände auf den Achsen).
//
//  Lösungselemente
//    Jedes Element kann  loesung: true  erhalten. Es erscheint dann nur dort,
//    wo Lösungen sichtbar sind (in Lösungsfarbe): in der Lehrerversion eines
//    Skripts bzw. im Lösungsteil eines Aufgabenblatts. Die Templates schalten
//    das über  loesungen-sichtbar.update(true)  ein.
// =====================================================================

#let loesungsfarbe = rgb("#c62828")
#let loesungen-sichtbar = state("loesungen-sichtbar", false)

// ---------- Notation ----------

// Trennstrich als Relation: verhindert, dass ein folgendes Minus als
// Rechenzeichen gesetzt wird, z.B. P(4 sep -1)
#let sep = math.class("relation", sym.bar.v)

#let DD = $bb(D)$
#let WW = $bb(W)$

// Funktionsdefinition mit geschweifter Klammer
#let fdef(term, f: $f$, d: DD, w: WW, x: $x$) = {
  let g = grid(columns: 3, column-gutter: 0.28em, row-gutter: 0.5em,
    align: (right, center, left),
    $#d$, $->$, $#w$, $#x$, $|->$, $display(#term)$)
  $#f: lr(\{ #box(g, baseline: 25%))$
}

// Zahl gerundet, mit Typst-Minus
#let zahlfmt(v, stellen: 2) = {
  let r = calc.round(v, digits: stellen)
  let s = if r == calc.round(r) { str(int(calc.abs(r))) } else { str(calc.abs(r)) }
  if r < 0 { $-#s$ } else { $#s$ }
}

#let grad(v) = [$#str(int(v))°$]

// ---------- Elemente für ks ----------
#let fkt(f, von: none, bis: none, farbe: black, dicke: 1pt, loesung: false, n: 240) = (
  typ: "fkt", f: f, von: von, bis: bis, farbe: farbe, dicke: dicke, loesung: loesung, n: n,
)
// Parameterkurve t ↦ (x(t), y(t)); none an einer Stelle unterbricht die Kurve
#let kurve(p, von, bis, farbe: black, dicke: 1pt, loesung: false, n: 240) = (
  typ: "kurve", p: p, von: von, bis: bis, farbe: farbe, dicke: dicke, loesung: loesung, n: n,
)
#let linienzug(..punkte, farbe: black, dicke: 1pt, gestrichelt: false, loesung: false) = (
  typ: "linienzug", punkte: punkte.pos(), farbe: farbe, dicke: dicke,
  gestrichelt: gestrichelt, loesung: loesung,
)
#let pkt(x, y, name: none, dx: 3pt, dy: -11pt, farbe: black, offen: false, loesung: false) = (
  typ: "pkt", x: x, y: y, name: name, dx: dx, dy: dy, farbe: farbe, offen: offen, loesung: loesung,
)
#let txt(x, y, inhalt, farbe: black, groesse: 8pt, loesung: false) = (
  typ: "txt", x: x, y: y, inhalt: inhalt, farbe: farbe, groesse: groesse, loesung: loesung,
)

// ---------- Koordinatensystem ----------
#let ks(
  x: (-5, 5), y: (-5, 5),
  ex: 0.5cm, ey: none,
  xgitter: 1, ygitter: 1,
  xbeschr: 1, ybeschr: 1,
  xname: $x$, yname: $y$,
  xformat: none,
  feingitter: none,
  ..elemente,
) = context {
  let mit-loesung = loesungen-sichtbar.get()
  let ey = if ey == none { ex } else { ey }
  let (x0, x1) = x
  let (y0, y1) = y
  let w = (x1 - x0) * ex
  let h = (y1 - y0) * ey
  let px(v) = (v - x0) * ex
  let py(v) = (y1 - v) * ey
  let ax = calc.clamp(0, x0, x1)
  let ay = calc.clamp(0, y0, y1)

  let ticks(a, b, s) = {
    let res = ()
    let k = calc.ceil(a / s - 1e-9)
    while k * s <= b + 1e-9 { res.push(k * s); k += 1 }
    res
  }
  let sichtbar(el) = mit-loesung or not el.loesung
  let farbe(el) = if el.loesung { loesungsfarbe } else { el.farbe }

  // Polylinie aus Punkten (in Koordinaten), aufgeteilt in sichtbare Stücke
  let zeichne(stuecke, strich) = for st in stuecke {
    if st.len() >= 2 {
      place(top + left, curve(
        stroke: strich,
        curve.move((px(st.first().at(0)), py(st.first().at(1)))),
        ..st.slice(1).map(p => curve.line((px(p.at(0)), py(p.at(1))))),
      ))
    }
  }
  let ymarge = (y1 - y0)
  let abtasten(punkt, a, b, n) = {
    let stuecke = ()
    let akt = ()
    for i in range(n + 1) {
      let t = a + (b - a) * i / n
      let p = punkt(t)
      if p == none or p.at(1) > y1 + ymarge or p.at(1) < y0 - ymarge {
        if akt.len() > 0 { stuecke.push(akt); akt = () }
      } else { akt.push(p) }
    }
    if akt.len() > 0 { stuecke.push(akt) }
    stuecke
  }

  pad(left: 7mm, right: 6mm, top: 3mm, bottom: 5mm, box(width: w, height: h, {
    // Gitter (bei feinem Gitter: Hauptlinien etwas kräftiger)
    if feingitter != none {
      let (fx, fy) = if type(feingitter) == array { feingitter } else { (feingitter, feingitter) }
      let fein = 0.25pt + luma(215)
      for v in ticks(x0, x1, fx) {
        place(top + left, line(start: (px(v), 0pt), end: (px(v), h), stroke: fein))
      }
      for v in ticks(y0, y1, fy) {
        place(top + left, line(start: (0pt, py(v)), end: (w, py(v)), stroke: fein))
      }
    }
    let haupt = if feingitter != none { 0.5pt + luma(150) } else { 0.4pt + luma(210) }
    for v in ticks(x0, x1, xgitter) {
      place(top + left, line(start: (px(v), 0pt), end: (px(v), h), stroke: haupt))
    }
    for v in ticks(y0, y1, ygitter) {
      place(top + left, line(start: (0pt, py(v)), end: (w, py(v)), stroke: haupt))
    }
    // Achsen mit Pfeilen
    place(top + left, line(start: (0pt, py(ay)), end: (w + 4pt, py(ay)), stroke: 0.8pt))
    place(top + left, line(start: (px(ax), h), end: (px(ax), -4pt), stroke: 0.8pt))
    place(top + left, polygon(fill: black,
      (w + 8pt, py(ay)), (w + 2pt, py(ay) - 2.5pt), (w + 2pt, py(ay) + 2.5pt)))
    place(top + left, polygon(fill: black,
      (px(ax), -8pt), (px(ax) - 2.5pt, -2pt), (px(ax) + 2.5pt, -2pt)))
    place(top + left, dx: w + 10pt, dy: py(ay) - 5pt, text(9pt, xname))
    place(top + left, dx: px(ax) + 5pt, dy: -10pt, text(9pt, yname))
    // Beschriftung (weiss hinterlegt, damit Kurven sie nicht verdecken)
    set text(7pt)
    for v in ticks(x0, x1, xbeschr) {
      if v != ax {
        place(top + left, line(start: (px(v), py(ay) - 2pt), end: (px(v), py(ay) + 2pt), stroke: 0.6pt))
        place(top + left, dx: px(v) - 1cm, dy: py(ay) + 3pt, box(width: 2cm, align(center,
          box(fill: white, inset: (x: 1pt), outset: (y: 1pt),
            if xformat != none { xformat(v) } else { zahlfmt(v) }))))
      }
    }
    for v in ticks(y0, y1, ybeschr) {
      if v != ay {
        place(top + left, line(start: (px(ax) - 2pt, py(v)), end: (px(ax) + 2pt, py(v)), stroke: 0.6pt))
        place(top + left, dx: px(ax) - 2cm - 3pt, dy: py(v) - 4pt,
          box(width: 2cm, height: 8pt, align(right + horizon, box(fill: white, inset: (x: 1pt), zahlfmt(v)))))
      }
    }
    if ax == 0 and ay == 0 {
      place(top + left, dx: px(0) - 2cm - 3pt, dy: py(0) + 3pt, box(width: 2cm, align(right, $0$)))
    }

    // Kurven (abgeschnitten am Rand)
    place(top + left, box(width: w, height: h, clip: true, {
      for el in elemente.pos() {
        if not sichtbar(el) { continue }
        let strich = (paint: farbe(el), thickness: el.at("dicke", default: 1pt), join: "round", cap: "round")
        if el.typ == "fkt" {
          let a = if el.von == none { x0 } else { calc.max(el.von, x0) }
          let b = if el.bis == none { x1 } else { calc.min(el.bis, x1) }
          zeichne(abtasten(t => (t, (el.f)(t)), a, b, el.n), strich)
        } else if el.typ == "kurve" {
          zeichne(abtasten(el.p, el.von, el.bis, el.n), strich)
        } else if el.typ == "linienzug" {
          if el.gestrichelt { strich.insert("dash", "dashed") }
          zeichne((el.punkte,), strich)
        }
      }
    }))
    // Punkte und Texte (nicht abgeschnitten)
    for el in elemente.pos() {
      if not sichtbar(el) { continue }
      if el.typ == "pkt" {
        let r = 1.7pt
        place(top + left, dx: px(el.x) - r, dy: py(el.y) - r,
          circle(radius: r, fill: if el.offen { white } else { farbe(el) }, stroke: 0.7pt + farbe(el)))
        if el.name != none {
          place(top + left, dx: px(el.x) + el.dx, dy: py(el.y) + el.dy,
            text(8pt, fill: farbe(el), el.name))
        }
      } else if el.typ == "txt" {
        place(top + left, dx: px(el.x) - 2cm, dy: py(el.y) - 0.6em,
          box(width: 4cm, align(center, text(el.groesse, fill: farbe(el), el.inhalt))))
      }
    }
  }))
}
