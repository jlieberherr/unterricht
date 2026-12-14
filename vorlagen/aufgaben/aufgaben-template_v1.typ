// =====================================================================
//  Template für Aufgabensammlungen mit Lang- und Kurzlösungen
//  (Layout nach den Aufgabenblättern des Gym Neufeld)
// =====================================================================
//
//  Jede Aufgabe enthält Aufgabenstellung, Langlösung und Kurzlösung:
//
//    #aufgabe[ Stellung ][ Langlösung ][ Kurzlösung ]
//
//  Modus (Parameter loesungen):
//    "keine"      nur Aufgaben
//    "kurz"       Aufgaben, Kurzlösungen direkt anschliessend (ohne Seitenumbruch)
//    "lang"       Aufgaben, Langlösungen ab neuer Seite
//    "beide"      Aufgaben, Lang- und Kurzlösungen ab neuer Seite
//    "nur-kurz"   nur Kurzlösungen (ohne Aufgaben)
//    "nur-lang"   nur Langlösungen (ohne Aufgaben)
//    "nur-beide"  nur Lang- und Kurzlösungen (ohne Aufgaben)
//  Den Modus wählt man im Dokument (loesungen: "kurz")
//  oder beim Kompilieren:  typst compile datei.typ --input loesungen=lang
//
//  Mit  kurz-neue-seite: true  beginnen die Kurzlösungen im Modus "kurz"
//  auf einer neuen Seite statt direkt nach der letzten Aufgabe.
//
//  In den "nur-…"-Modi werden Aufgaben und Zwischentitel ausgeblendet.
//  Anderer Inhalt direkt im Dokument (Text ausserhalb von #aufgabe)
//  bliebe sichtbar, gehört also in die Aufgabenstellung.
//
//  Hilfsfunktionen:
//    #teile(spalten: 4, $…$, $…$, …)   Teilaufgaben a), b), … in Spalten
//    #kurz($…$, $…$, …)                Kurzresultate a) …  b) … im Fliesstext
//    #abschnitt[Titel]                 Zwischentitel (erscheint auch im Lösungsteil)
// =====================================================================

#import "/vorlagen/bausteine.typ": loesungen-sichtbar, loesungsfarbe, zahlfmt

#let aufgabe-zaehler = counter("aufgabe")
#let aufgaben-sichtbar = state("aufgaben-sichtbar", true)
#let modi = ("keine", "kurz", "lang", "beide", "nur-kurz", "nur-lang", "nur-beide")
#let label-breite = 1.15cm

// Buchstabe für Teilaufgabe i (0 → a, 1 → b, …)
#let tbuchstabe(i) = numbering("a)", i + 1)

// ---------- Teilaufgaben in Spalten ----------
#let teile(spalten: 4, zeilenabstand: 1.1em, ..items) = {
  let items = items.pos()
  grid(
    columns: (1fr,) * spalten,
    column-gutter: 0.8em,
    row-gutter: zeilenabstand,
    ..items.enumerate().map(((i, x)) => grid(
      columns: (1.6em, 1fr),
      tbuchstabe(i), x,
    )),
  )
}

// ---------- Kurzresultate im Fliesstext ----------
#let kurz(..items) = {
  let items = items.pos()
  items.enumerate()
    .map(((i, x)) => box[#tbuchstabe(i) #h(0.15em) #x])
    .join(h(1.3em, weak: true))
}

// ---------- Wertetabelle + Graph ----------
// Senkrechte Wertetabelle neben einem Koordinatensystem. In der Aufgabe
// bleiben die Funktionswerte leer; im Lösungsteil erscheinen sie (und
// ks-Elemente mit loesung: true) automatisch in Lösungsfarbe. Dieselbe
// Funktion kann deshalb in Stellung und Langlösung verwendet werden:
//   #let a = wertetabelle-graph($f(x) = x^2$, (-2, -1, 0, 1, 2), x => x * x,
//     ks(x: (-3, 3), y: (-1, 5), fkt(x => x * x, loesung: true)))
#let wertetabelle-graph(name: none, term, xs, f, graph, stellen: 2) = block(breakable: false, {
  if name != none { strong(name); h(0.4em) }
  term
  v(0.1em)
  grid(columns: (auto, auto), column-gutter: 0.3em, align: horizon,
    context {
      let sichtbar = loesungen-sichtbar.get()
      set text(size: 9pt)
      table(columns: 2, align: center + horizon, inset: (x: 4pt, y: 2.6pt),
        [$x$], [$f(x)$],
        ..xs.map(x => {
          let w = zahlfmt(f(x), stellen: stellen)
          (zahlfmt(x), if sichtbar { text(fill: loesungsfarbe, w) } else { hide(w) })
        }).flatten(),
      )
    },
    graph,
  )
})

// ---------- Aufgabe mit hängender Nummer «A1.» ----------
#let mit-label(lbl, inhalt) = grid(
  columns: (label-breite, 1fr),
  strong(lbl), inhalt,
)

#let aufgabe(stellung, lang, kurz) = {
  aufgabe-zaehler.step()
  context if aufgaben-sichtbar.get() {
    block(above: 1.3em, below: 0pt, breakable: false,
      mit-label[A#aufgabe-zaehler.display().][#stellung])
  }
  [#metadata((art: "aufgabe", lang: lang, kurz: kurz)) <eintrag>]
}

// ---------- Zwischentitel ----------
#let abschnitt(titel) = {
  context if aufgaben-sichtbar.get() { heading(level: 2, titel) }
  [#metadata((art: "abschnitt", titel: titel)) <eintrag>]
}

// ---------- Lösungsteil ----------
#let loesungsteil(modus, kurz-neue-seite: false) = context {
  let eintraege = query(<eintrag>)
  loesungen-sichtbar.update(true) // ks-Elemente mit loesung: true einblenden
  let nur = modus.starts-with("nur-")
  let modus = modus.trim("nur-", at: start)
  let name = if modus == "kurz" [Kurzlösungen]
    else if modus == "lang" [Langlösungen]
    else [Lösungen]

  if nur {
    // Titel des Blatts steht schon da; Art der Lösungen als Untertitel
    block(above: 0pt, below: 1em, text(size: 12.5pt, weight: "bold", name))
  } else if modus == "kurz" and not kurz-neue-seite {
    // direkt nach der letzten Aufgabe weiter, mit Trennlinie abgesetzt;
    // Titel und Linie bleiben mit der ersten Lösung auf derselben Seite
    v(2.5em, weak: true)
    block(sticky: true, below: 0.9em, {
      line(length: 100%, stroke: 0.8pt + luma(120))
      v(0.5em)
      text(size: 11pt, weight: "bold", name)
    })
  } else {
    pagebreak(weak: true)
    heading(level: 1, outlined: false, name)
  }

  // Kurzlösungen im Anschluss an die Aufgaben: kleinere Schrift
  set text(size: 9pt) if modus == "kurz" and not nur

  for m in eintraege {
    let e = m.value
    if e.art == "abschnitt" {
      block(above: 1.4em, below: 0.8em, sticky: true, text(weight: "bold", e.titel))
    } else {
      let nr = aufgabe-zaehler.at(m.location()).first()
      let lbl = link(m.location())[A#nr]
      if modus == "kurz" {
        block(above: 0.7em, below: 0pt, mit-label(lbl, e.kurz))
      } else {
        block(above: 1.1em, below: 0pt, breakable: true, mit-label(lbl, {
          e.lang
          if modus == "beide" {
            block(above: 0.7em, inset: 7pt, radius: 3pt, width: 100%,
              fill: luma(240))[*Resultat:* #e.kurz]
          }
        }))
      }
    }
  }
}

// ---------- Rahmen ----------
#let blatt(
  titel: [],
  kopf-links: [Gym Neufeld],
  kopf-mitte: none,
  kopf-rechts: [],
  // Pfad zum Logo (absolut ab Projektwurzel, z.B. "/ressourcen/logo.png").
  // Typst kann nicht prüfen, ob eine Datei existiert; das Logo wird deshalb
  // standardmässig nur verwendet, wenn es beim Kompilieren übergeben wird:
  //   typst compile --root . datei.typ --input logo=/ressourcen/logo.png
  // (erledigt build.ps1 bzw. die VS-Code-Einstellung automatisch).
  logo: sys.inputs.at("logo", default: none),
  logo-anker: 0.4305, // Anteil der Logobreite, der in den linken Rand ragt (0 = bündig);
                      // 0.4305: Querstrich des Gym-Neufeld-Logos bündig mit dem Text
  loesungen: sys.inputs.at("loesungen", default: "keine"),
  kurz-neue-seite: false, // Kurzlösungen (Modus "kurz") ab neuer Seite
  body,
) = {
  assert(loesungen in modi,
    message: "loesungen muss einer der Werte " + modi.map(repr).join(", ") + " sein")

  set document(title: titel)
  set text(lang: "de", region: "ch", font: "Calibri", size: 11pt)
  set par(leading: 0.6em, spacing: 0.75em)
  set enum(numbering: "a)", indent: 0pt, body-indent: 0.6em, spacing: 0.6em)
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
          kopf-links,
          align(center, kopf-mitte),
          align(right, kopf-rechts))
      }
    },
    footer: context align(center, text(size: 10pt, counter(page).display())),
  )
  show heading.where(level: 1): set text(size: 15pt)
  show heading.where(level: 1): set block(above: 0pt, below: 1.1em)
  show heading.where(level: 2): set text(size: 12.5pt)
  show heading.where(level: 2): set block(above: 1.6em, below: 0.4em)

  heading(level: 1, outlined: false, titel)
  if loesungen.starts-with("nur-") { aufgaben-sichtbar.update(false) }
  body

  if loesungen != "keine" { loesungsteil(loesungen, kurz-neue-seite: kurz-neue-seite) }
}
