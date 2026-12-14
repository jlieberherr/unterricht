#import "/vorlagen/skript/skript-template_v1.typ": *
#import "/vorlagen/bausteine.typ": *

#show: skript.with(
  titel: [Lineare Funktionen],
  kopf-rechts: [GYM2],
)

// =====================================================================
= Repetition: Geraden in der Ebene
// =====================================================================

Im Kapitel über lineare Gleichungssysteme haben wir gesehen: Die Lösungen einer linearen Gleichung in zwei Unbekannten bilden im Koordinatensystem eine Gerade. Wir fassen das Wichtigste zusammen.

== Die Steigung

#grid(columns: (1fr, auto), column-gutter: 1em, align: (left + horizon, center),
  definition[Steigung][
    Sind $P_1(x_1 sep y_1)$ und $P_2(x_2 sep y_2)$ zwei Punkte einer Geraden mit $x_1 != x_2$, so heisst
    $ m = "Höhendifferenz" / "Horizontaldifferenz" = (Delta y) / (Delta x) = #luecke(min: 2.5cm)[$display((y_2 - y_1) / (x_2 - x_1))$] $
    die *Steigung* der Geraden.
  ],
  ks(x: (-1, 6), y: (-1, 5), ex: 0.55cm,
    fkt(x => 0.75 * x + 0.25, dicke: 1.2pt),
    linienzug((1, 1), (5, 1), (5, 4), gestrichelt: true),
    pkt(1, 1, name: $P_1$, dx: -12pt, dy: -12pt), pkt(5, 4, name: $P_2$, dx: -14pt, dy: -6pt),
    txt(3, 0.55)[$Delta x$], txt(5.45, 2.5)[$Delta y$],
  ),
)

Die Steigung hängt nicht davon ab, welche zwei Punkte der Geraden man wählt: Alle Steigungsdreiecke einer Geraden sind ähnlich.

- Ist $m > 0$, so #luecke(min: 3cm)[steigt] die Gerade (von links nach rechts gelesen).
- Ist $m < 0$, so #luecke(min: 3cm)[fällt] die Gerade.
- Ist $m = 0$, so ist die Gerade #luecke(min: 3cm)[horizontal].
- Bei einer vertikalen Geraden ist $Delta x = 0$. Die Steigung ist #luecke(min: 3.5cm)[nicht definiert].

#uebung-fest[
  Berechnen Sie die Steigung der Geraden durch die beiden Punkte.
  #grid(columns: (1fr, 1fr), column-gutter: 1.5em, row-gutter: 0.4em,
    [a) #h(0.3em) $A(1 sep 2)$, $B(4 sep 8)$ #raum(extra: 0.4cm)[$m = (8 - 2)/(4 - 1) = 6/3 = 2$]],
    [b) #h(0.3em) $C(-2 sep 3)$, $D(2 sep 1)$ #raum(extra: 0.4cm)[$m = (1 - 3)/(2 - (-2)) = (-2)/4 = -1/2$]],
    [c) #h(0.3em) $E(-3 sep -1)$, $F(5 sep -1)$ #raum(extra: 0.4cm)[$m = (-1 - (-1))/(5 - (-3)) = 0/8 = 0$ (horizontal)]],
    [d) #h(0.3em) $G(2 sep -1)$, $H(2 sep 4)$ #raum(extra: 0.4cm)[$Delta x = 0$: vertikale Gerade, Steigung nicht definiert]],
  )
]

== Die Funktionsform einer Geraden

Eine lineare Gleichung $a x + b y + c = 0$ mit $b != 0$ kann man nach $y$ auflösen. Man erhält die Funktionsform der Geraden.

#satz[Funktionsform][
  Jede nicht vertikale Gerade hat eine Gleichung der Form
  $ y = m x + q. $
  - $m$ ist die #luecke(min: 3.5cm)[Steigung] der Geraden.
  - $q$ heisst #luecke(min: 3.5cm)[$y$-Achsenabschnitt]: Die Gerade schneidet die $y$-Achse im Punkt #luecke(min: 2cm)[$(0 sep q)$].
  Ist $b = 0$, so lautet die Gleichung $a x + c = 0$, also #luecke(min: 2cm)[$x = -c/a$]. Die Gerade ist #luecke(min: 2.2cm)[vertikal] und hat keine Funktionsform.
]

#block(breakable: false)[
*Beispiel:* Die Gerade $g$ mit der Gleichung $2x + 3y - 6 = 0$.
#grid(columns: (1fr, auto), column-gutter: 1em, align: (left + top, center),
  [
    Nach $y$ auflösen:
    #raum(extra: 0.2cm)[
      $3y = -2x + 6 quad => quad y = -2/3 x + 2$ \
      Also: $m = -2/3$, #h(0.5em) $q = 2$
    ]
    So zeichnet man die Gerade:
    + Punkt #luecke(min: 1.8cm)[$(0 sep 2)$] auf der $y$-Achse einzeichnen.
    + Steigungsdreieck anhängen: #luecke(min: 1cm)[$3$] nach rechts, #luecke(min: 1cm)[$2$] nach unten.
    + Gerade durch die beiden Punkte zeichnen.
  ],
  ks(x: (-2, 5), y: (-2, 4), ex: 0.55cm,
    fkt(x => -2 / 3 * x + 2, loesung: true, dicke: 1.2pt),
    linienzug((0, 2), (3, 2), (3, 0), gestrichelt: true, loesung: true),
    pkt(0, 2, loesung: true), pkt(3, 0, loesung: true),
  ),
)
]

#uebung-fest[
  Bringen Sie die Gleichung in Funktionsform, geben Sie $m$ und $q$ an und zeichnen Sie die Gerade.
  #grid(columns: (1fr, auto), column-gutter: 1em, align: (left + top, center),
    [
      + $3x - y - 1 = 0$
        #raum[$y = 3x - 1$; #h(0.4em) $m = 3$, $q = -1$]
      + $x + 2y - 4 = 0$
        #raum[$y = -1/2 x + 2$; #h(0.4em) $m = -1/2$, $q = 2$]
      + $4x - 3y - 6 = 0$
        #raum[$y = 4/3 x - 2$; #h(0.4em) $m = 4/3$, $q = -2$]
      + $2y - 6 = 0$
        #raum[$y = 3$; #h(0.4em) $m = 0$, $q = 3$ (horizontal)]
      + $3x + 6 = 0$
        #raum[$x = -2$: vertikal, keine Funktionsform]
    ],
    ks(x: (-5, 5), y: (-5, 5), ex: 0.48cm,
      fkt(x => 3 * x - 1, loesung: true, dicke: 1.1pt),
      fkt(x => -0.5 * x + 2, loesung: true, dicke: 1.1pt),
      fkt(x => 4 / 3 * x - 2, loesung: true, dicke: 1.1pt),
      fkt(x => 3, loesung: true, dicke: 1.1pt),
      linienzug((-2, -5), (-2, 5), loesung: true, dicke: 1.1pt),
      txt(2.4, 4.6, loesung: true)[a)], txt(-4.3, 4.4, loesung: true)[b)],
      txt(4.1, 2.4, loesung: true)[c)], txt(-4.4, 3.4, loesung: true)[d)],
      txt(-1.6, -4.5, loesung: true)[e)],
    ),
  )
]

== Die Funktionsform aus dem Graphen

Am Graphen liest man zuerst $q$ ab (Schnittpunkt mit der $y$-Achse). Dann sucht man zwei Punkte mit ganzzahligen Koordinaten und bestimmt mit einem Steigungsdreieck die Steigung $m$. Bei einer vertikalen Geraden liest man ab, wo sie die $x$-Achse schneidet.

#uebung-fest[
  Bestimmen Sie die Gleichungen der vier Geraden, wenn möglich in Funktionsform.
  #grid(columns: (auto, 1fr), column-gutter: 1.5em, align: (center, left + horizon),
    ks(x: (-5, 5), y: (-5, 5), ex: 0.5cm,
      fkt(x => 0.75 * x + 1, dicke: 1.1pt),
      fkt(x => -2 * x + 3, dicke: 1.1pt),
      fkt(x => -2, dicke: 1.1pt),
      linienzug((-3, -5), (-3, 5), dicke: 1.1pt),
      txt(4.4, 3.7)[$g_1$], txt(-1.4, 4.6)[$g_2$],
      txt(4.4, -1.6)[$g_3$], txt(-3.5, 4.6)[$g_4$],
    ),
    [
      $g_1$: #h(0.5em) #luecke(min: 3.5cm)[$y = 3/4 x + 1$] \ #v(0.8em)
      $g_2$: #h(0.5em) #luecke(min: 3.5cm)[$y = -2x + 3$] \ #v(0.8em)
      $g_3$: #h(0.5em) #luecke(min: 3.5cm)[$y = -2$ (horizontal)] \ #v(0.8em)
      $g_4$: #h(0.5em) #luecke(min: 3.5cm)[$x = -3$ (vertikal, keine Funktionsform)]
    ],
  )
]

== Die Funktionsform aus Steigung und Punkt oder aus zwei Punkten

#block(breakable: false)[
*Steigung und Punkt gegeben:* Gesucht ist die Gerade mit Steigung $m = 3$ durch den Punkt $P(2 sep 1)$.
#raum(extra: 0.2cm)[
  Ansatz: $y = 3x + q$. Koordinaten von $P$ einsetzen: $1 = 3 dot 2 + q quad => quad q = -5$ \
  Also: $y = 3x - 5$
]
]

#block(breakable: false)[
*Zwei Punkte gegeben:* Gesucht ist die Gerade durch $A(-1 sep 4)$ und $B(3 sep -4)$.
#raum(extra: 0.2cm)[
  Steigung: $m = (-4 - 4)/(3 - (-1)) = (-8)/4 = -2$ \
  Ansatz: $y = -2x + q$. Koordinaten von $A$ einsetzen: $4 = -2 dot (-1) + q quad => quad q = 2$ \
  Also: $y = -2x + 2$ #h(1em) (Kontrolle mit $B$: $-2 dot 3 + 2 = -4$ #sym.checkmark)
]
]

#uebung-fest[
  Bestimmen Sie die Funktionsform der Geraden.
  + Die Gerade hat die Steigung $m = -1/2$ und geht durch $P(4 sep 1)$.
    #raum(extra: 0.3cm)[$1 = -1/2 dot 4 + q => q = 3$. #h(0.5em) $y = -1/2 x + 3$]
  + Die Gerade geht durch $A(1 sep 3)$ und $B(3 sep 7)$.
    #raum(extra: 0.3cm)[$m = 4/2 = 2$; #h(0.3em) $3 = 2 dot 1 + q => q = 1$. #h(0.5em) $y = 2x + 1$]
  + Die Gerade geht durch $C(-2 sep 5)$ und $D(4 sep 2)$.
    #raum(extra: 0.3cm)[$m = (2 - 5)/(4 - (-2)) = -3/6 = -1/2$; #h(0.3em) $5 = -1/2 dot (-2) + q => q = 4$. #h(0.5em) $y = -1/2 x + 4$]
  + Die Gerade geht durch $E(2 sep -3)$ und $F(-4 sep -3)$.
    #raum(extra: 0.3cm)[$m = 0/(-6) = 0$. #h(0.5em) $y = -3$]
  + Die Gerade geht durch $P(-3 sep 2)$ und ist parallel zur Geraden $y = 2/3 x + 5$.
    #raum(extra: 0.3cm)[Parallele Geraden haben die gleiche Steigung: $m = 2/3$; #h(0.3em) $2 = 2/3 dot (-3) + q => q = 4$. #h(0.5em) $y = 2/3 x + 4$]
]

// =====================================================================
= Lineare Funktionen
// =====================================================================

Bisher haben wir Geraden als Lösungsmengen von Gleichungen betrachtet. Die Gleichung $y = m x + q$ kann man aber auch als Zuordnung lesen: Jedem $x$ wird #luecke(min: 2.2cm)[genau ein] $y$ zugeordnet, nämlich $y = m x + q$. Es handelt sich also um eine Funktion.

#definition[Lineare Funktion][
  Eine Funktion der Form #h(0.6em) #fdef($m x + q$, d: $RR$, w: $RR$) #h(0.6em) mit $m, q in RR$ heisst *lineare Funktion*.

  - Der Graph einer linearen Funktion ist eine #luecke(min: 3cm)[Gerade] mit Steigung $m$ und $y$-Achsenabschnitt $q$.
  - Ist $m = 0$, so ist $f(x) = q$ für alle $x$. $f$ heisst dann #luecke(min: 3.5cm)[konstante Funktion].
]

#hinweis[Jede nicht vertikale Gerade ist der Graph einer linearen Funktion. Eine vertikale Gerade $x = k$ ist dagegen kein Graph einer Funktion: Sie verletzt den #luecke(min: 3cm)[Vertikalentest], denn zu $x = k$ gehören unendlich viele $y$-Werte.]

== Gleichmässige Zunahme

#satz[Änderung einer linearen Funktion][
  Ist $f(x) = m x + q$ und nimmt $x$ um $Delta x$ zu, so ändert sich der Funktionswert um #luecke(min: 2.2cm)[$m dot Delta x$].
  Insbesondere: Nimmt $x$ um $1$ zu, so ändert sich $f(x)$ um #luecke(min: 1.2cm)[$m$].
]

*Begründung:* #raum(extra: 0.2cm)[$f(x + Delta x) - f(x) = m(x + Delta x) + q - (m x + q) = m x + m dot Delta x + q - m x - q = m dot Delta x$]

Daraus folgt: In einer Wertetabelle einer linearen Funktion gehören zu gleichen Schritten in $x$ immer #luecke(min: 3cm)[gleiche] Schritte in $y$. So erkennt man lineare Funktionen an ihrer Wertetabelle.

*Beispiel:*
#align(center, table(
  columns: 6, align: center + horizon, inset: 6pt,
  [$x$], [$0$], [$1$], [$2$], [$3$], [$4$],
  [$f(x)$], [$5$], [$3.5$], [$2$], [$0.5$], [$-1$],
))
Pro Schritt nach rechts nimmt $y$ um #luecke(min: 1.2cm)[$1.5$] ab. Also ist $m =$ #luecke(min: 1.2cm)[$-1.5$], $q =$ #luecke(min: 1.2cm)[$5$] und $f(x) =$ #luecke(min: 2.5cm)[$-1.5x + 5$].

#uebung-fest[
  Gehört die Wertetabelle zu einer linearen Funktion? Bestimmen Sie gegebenenfalls den Funktionsterm.
  #let tab(xs, ys) = table(
    columns: xs.len() + 1, align: center, inset: 5pt,
    [$x$], ..xs.map(v => [$#v$]),
    [$y$], ..ys.map(v => [$#v$]),
  )
  #grid(columns: (1fr, 1fr), column-gutter: 1.5em, row-gutter: 0.5em,
    [a) #tab((0, 1, 2, 3, 4), (-3, -1, 1, 3, 5))
      #raum(extra: 0.4cm)[Linear: $Delta y = 2$ pro Schritt. #h(0.3em) $f(x) = 2x - 3$]],
    [b) #tab((0, 1, 2, 3, 4), (1, 2, 4, 8, 16))
      #raum(extra: 0.4cm)[Nicht linear: Die Zunahmen $1, 2, 4, 8$ sind nicht gleich.]],
    [c) #tab((-2, 0, 2, 4, 6), (7, 6, 5, 4, 3))
      #raum(extra: 0.4cm)[Linear: $Delta y = -1$ pro $Delta x = 2$, also $m = -1/2$. #h(0.3em) $f(x) = -1/2 x + 6$]],
    [d) #tab((0, 2, 3, 5, 6), (1, 5, 7, 11, 13))
      #raum(extra: 0.4cm)[Linear (Schritte ungleich, aber $(Delta y)/(Delta x) = 2$ überall). #h(0.3em) $f(x) = 2x + 1$]],
  )
]

== Nullstelle

#block(breakable: false)[
Die Nullstelle einer linearen Funktion $f(x) = m x + q$ mit $m != 0$ erhält man aus der Gleichung $f(x) = 0$:
#raum(extra: 0.1cm)[$m x + q = 0 quad => quad m x = -q quad => quad x = -q/m$]
Der Graph schneidet die $x$-Achse also im Punkt #luecke(min: 2.5cm)[$(-q/m sep 0)$]. Eine konstante Funktion $f(x) = q$ mit $q != 0$ hat #luecke(min: 2.5cm)[keine Nullstelle].
]

#uebung-fest[
  Bestimmen Sie die Schnittpunkte des Graphen mit den beiden Koordinatenachsen.
  #grid(columns: (1fr, 1fr), column-gutter: 1.5em, row-gutter: 0.4em,
    [a) #h(0.3em) $f(x) = 3x - 6$ #raum(extra: 0.3cm)[$y$-Achse: $(0 sep -6)$; #h(0.3em) $x$-Achse: $3x = 6 => (2 sep 0)$]],
    [b) #h(0.3em) $g(x) = -1/2 x + 4$ #raum(extra: 0.3cm)[$y$-Achse: $(0 sep 4)$; #h(0.3em) $x$-Achse: $1/2 x = 4 => (8 sep 0)$]],
    [c) #h(0.3em) $h(x) = 2/3 x + 1$ #raum(extra: 0.3cm)[$y$-Achse: $(0 sep 1)$; #h(0.3em) $x$-Achse: $(-1.5 sep 0)$]],
    [d) #h(0.3em) $k(x) = 4$ #raum(extra: 0.3cm)[$y$-Achse: $(0 sep 4)$; #h(0.3em) keine Nullstelle]],
  )
]

#uebung-fest[
  Von einer linearen Funktion $f$ weiss man: $f(2) = 5$ und $f(6) = 3$.
  + Bestimmen Sie den Funktionsterm von $f$.
    #raum(extra: 0.5cm)[Die Punkte $(2 sep 5)$ und $(6 sep 3)$ liegen auf dem Graphen. $m = (3 - 5)/(6 - 2) = -1/2$; #h(0.3em) $5 = -1/2 dot 2 + q => q = 6$. #h(0.5em) $f(x) = -1/2 x + 6$]
  + Bestimmen Sie $f(10)$ und die Nullstelle von $f$.
    #raum(extra: 0.3cm)[$f(10) = -5 + 6 = 1$; #h(0.5em) Nullstelle: $-1/2 x + 6 = 0 => x = 12$]
]

== Schnittpunkt zweier Graphen

#block(breakable: false)[
Ein gemeinsamer Punkt der Graphen von $f$ und $g$ hat für beide Funktionen den gleichen $y$-Wert. Man setzt deshalb #luecke(min: 2.5cm)[$f(x) = g(x)$] und löst nach $x$ auf. Das entspricht dem Lösen eines linearen Gleichungssystems mit zwei Unbekannten.

*Beispiel:* $f(x) = 2x - 1$ und $g(x) = -x + 5$
#raum(extra: 0.2cm)[$2x - 1 = -x + 5 quad => quad 3x = 6 quad => quad x = 2$; #h(0.5em) $y = f(2) = 3$. #h(0.5em) Schnittpunkt $S(2 sep 3)$]
Haben $f$ und $g$ die gleiche Steigung (und verschiedene $y$-Achsenabschnitte), so sind die Graphen #luecke(min: 2.5cm)[parallel] und es gibt keinen Schnittpunkt.
]

#uebung-fest[
  Berechnen Sie den Schnittpunkt der Graphen von $f$ und $g$.
  #grid(columns: (1fr, 1fr), column-gutter: 1.5em, row-gutter: 0.4em,
    [a) #h(0.3em) $f(x) = 3x - 4$, #h(0.3em) $g(x) = x + 2$ #raum(extra: 0.5cm)[$3x - 4 = x + 2 => x = 3$; #h(0.3em) $S(3 sep 5)$]],
    [b) #h(0.3em) $f(x) = 1/2 x + 1$, #h(0.3em) $g(x) = -x + 4$ #raum(extra: 0.5cm)[$3/2 x = 3 => x = 2$; #h(0.3em) $S(2 sep 2)$]],
    [c) #h(0.3em) $f(x) = 2x + 3$, #h(0.3em) $g(x) = 2x - 1$ #raum(extra: 0.5cm)[Gleiche Steigung: parallel, kein Schnittpunkt]],
    [d) #h(0.3em) $f(x) = -2x + 1$, #h(0.3em) $g(x) = 3$ #raum(extra: 0.5cm)[$-2x + 1 = 3 => x = -1$; #h(0.3em) $S(-1 sep 3)$]],
  )
]

// =====================================================================
= Proportionalitäten
// =====================================================================

#definition[Proportionalität][
  Eine lineare Funktion mit $q = 0$, also #h(0.5em) $f(x) = m x$, #h(0.5em) heisst *Proportionalität*. Man sagt: $y$ ist proportional zu $x$.
  - Der Graph einer Proportionalität ist eine Gerade durch den #luecke(min: 3cm)[Ursprung].
  - Die Steigung $m$ heisst *Proportionalitätsfaktor*.
]

#satz[Eigenschaften der Proportionalität][
  Ist $f(x) = m x$ eine Proportionalität, so gilt:
  + Wird $x$ mit einer Zahl $k$ multipliziert, so wird auch $f(x)$ #luecke(min: 4.5cm)[mit $k$ multipliziert]: #h(0.5em) $f(k x) = k dot f(x)$. \
    Doppelt so viel $x$ ergibt also #luecke(min: 3.5cm)[doppelt so viel $y$].
  + Für $x != 0$ ist der Quotient $display(f(x)/x)$ #luecke(min: 3cm)[konstant], nämlich gleich #luecke(min: 1cm)[$m$].
]

*Begründung:* #raum(extra: 0.2cm)[
  + $f(k x) = m dot k x = k dot m x = k dot f(x)$
  + $display(f(x)/x = (m x)/x = m)$
]

*Beispiele:* Der Preis von Äpfeln ist proportional zum Gewicht (bei 3.20 Fr. pro kg: $f(x) = 3.2 x$). Bei konstanter Geschwindigkeit ist der zurückgelegte Weg proportional zur Fahrzeit (bei $80 "km/h"$: $s(t) = 80 t$).

#hinweis[Nicht jede lineare Funktion ist eine Proportionalität! Beim Taxi mit $f(x) = 3x + 6$ (Grundtaxe 6 Fr., 3 Fr. pro km) kosten $2 "km"$ #luecke(min: 1.5cm)[12] Fr., $4 "km"$ aber nicht das Doppelte, sondern #luecke(min: 1.5cm)[18] Fr.]

#uebung-fest[
  Ist die Zuordnung eine Proportionalität, eine lineare Funktion, die keine Proportionalität ist, oder keine lineare Funktion? Geben Sie, wenn möglich, den Funktionsterm an.
  + Anzahl Gipfeli (zu je 1.20 Fr.) $|->$ Preis in Fr.
    #raum[Proportionalität: $f(x) = 1.2 x$]
  + Mietdauer in h $|->$ Kosten in Fr. für ein Mietvelo (Grundgebühr 5 Fr., pro Stunde 2 Fr.)
    #raum[Linear, keine Proportionalität: $f(x) = 2x + 5$]
  + Seitenlänge eines Quadrats $|->$ Umfang des Quadrats
    #raum[Proportionalität: $f(x) = 4x$]
  + Seitenlänge eines Quadrats $|->$ Flächeninhalt des Quadrats
    #raum[Keine lineare Funktion: $f(x) = x^2$ (doppelte Seite, vierfache Fläche)]
  + Alter eines Menschen in Jahren $|->$ Körpergrösse in cm
    #raum[Keine lineare Funktion: Man wächst nicht gleichmässig (und irgendwann gar nicht mehr).]
]

#uebung-fest[
  Die Tabelle gehört zu einer Proportionalität. Ergänzen Sie sie und geben Sie den Funktionsterm an.
  #align(center, table(
    columns: 6, align: center + horizon, inset: 6pt,
    [$x$], [$2$], [$5$], luecke(min: 1cm)[$8$], [$12$], luecke(min: 1cm)[$0.4$],
    [$y$], [$7$], luecke(min: 1cm)[$17.5$], [$28$], luecke(min: 1cm)[$42$], [$1.4$],
  ))
  #raum(extra: 0.2cm)[$m = 7/2 = 3.5$, #h(0.5em) $f(x) = 3.5 x$]
]

// =====================================================================
= Anwendungen
// =====================================================================

In Anwendungen haben die Steigung und der $y$-Achsenabschnitt eine konkrete Bedeutung:

- $q = f(0)$ ist der #luecke(min: 3.5cm)[Anfangswert], z.B. eine Grundgebühr oder ein Anfangsbestand.
- $m$ ist die #luecke(min: 3.5cm)[Änderungsrate]: So viel ändert sich $y$, wenn $x$ um eine Einheit zunimmt. Die Einheit von $m$ ist #luecke(min: 4.5cm)[Einheit von $y$ / Einheit von $x$].

#block(breakable: false)[
*Beispiel:* Eine Kerze ist $24 "cm"$ hoch. Sie brennt pro Stunde $1.5 "cm"$ ab. Der Brenndauer $t$ (in h) wird die Höhe $h$ (in cm) zugeordnet.
#grid(columns: (1fr, auto), column-gutter: 1em, align: (left + top, center),
  [
    Funktionsterm: #h(0.3em) $h(t) =$ #luecke(min: 3cm)[$-1.5 t + 24$]

    #v(0.4em)
    $m =$ #luecke(min: 2.5cm)[$-1.5 "cm/h"$], #h(0.5em) $q =$ #luecke(min: 2.5cm)[$24 "cm"$]

    #v(0.4em)
    Nach wie vielen Stunden ist die Kerze abgebrannt?
    #raum[$-1.5 t + 24 = 0 => t = 16$: nach $16 "h"$]

    Sinnvolle Definitionsmenge und Bildmenge:
    #raum[$DD = {t sep 0 <= t <= 16}$, #h(0.5em) $h(DD) = {y sep 0 <= y <= 24}$]
  ],
  ks(x: (0, 18), y: (0, 26), ex: 0.32cm, ey: 0.17cm, xgitter: 2, xbeschr: 4, ygitter: 2, ybeschr: 4,
    xname: [$t$ (h)], yname: [$h$ (cm)],
    fkt(t => -1.5 * t + 24, von: 0, bis: 16, loesung: true, dicke: 1.2pt),
    pkt(0, 24, loesung: true), pkt(16, 0, loesung: true),
  ),
)
]

#uebung-fest[
  Ein Handyabo A kostet pro Monat 20 Fr. Grundgebühr und zusätzlich 0.10 Fr. pro Gesprächsminute. Abo B hat keine Grundgebühr, kostet aber 0.35 Fr. pro Minute.
  + Geben Sie die monatlichen Kosten $A(x)$ und $B(x)$ in Abhängigkeit der Gesprächsdauer $x$ (in min) an. Welche der beiden Funktionen ist eine Proportionalität?
    #raum(extra: 0.2cm)[$A(x) = 0.1 x + 20$, #h(0.5em) $B(x) = 0.35 x$. #h(0.5em) $B$ ist eine Proportionalität.]
  + Zeichnen Sie die Graphen beider Funktionen.
    #align(center, ks(x: (0, 120), y: (0, 45), ex: 0.09cm, ey: 0.11cm,
      xgitter: 10, xbeschr: 20, ygitter: 5, ybeschr: 10,
      xname: [$x$ (min)], yname: [Fr.],
      fkt(x => 0.1 * x + 20, loesung: true, dicke: 1.2pt),
      fkt(x => 0.35 * x, loesung: true, dicke: 1.2pt),
      txt(112, 34, loesung: true)[$A$], txt(112, 43, loesung: true)[$B$],
    ))
  + Ab wie vielen Gesprächsminuten pro Monat ist Abo A günstiger?
    #raum(extra: 0.3cm)[$0.35 x = 0.1 x + 20 => 0.25 x = 20 => x = 80$. Ab $80$ Minuten ist A günstiger.]
]

#uebung-fest[
  In der Atmosphäre nimmt die Temperatur mit zunehmender Höhe ab, und zwar um etwa $0.65 °"C"$ pro $100 "m"$. In Bern ($540 "m"$ ü. M.) misst man $15 °"C"$.
  + Bestimmen Sie die Temperatur $T(h)$ in Abhängigkeit der Höhe $h$ (in m ü. M.).
    #raum(extra: 0.5cm)[$m = -0.65/100 = -0.0065 °"C/m"$; #h(0.3em) $15 = -0.0065 dot 540 + q => q = 18.51$. #h(0.5em) $T(h) = -0.0065 h + 18.51$]
  + Welche Temperatur erwartet man auf dem Jungfraujoch ($3466 "m"$ ü. M.)?
    #raum(extra: 0.3cm)[$T(3466) = -0.0065 dot 3466 + 18.51 approx -4.0 °"C"$]
  + Auf welcher Höhe liegt die Nullgradgrenze?
    #raum(extra: 0.3cm)[$-0.0065 h + 18.51 = 0 => h approx 2848$. Etwa auf $2850 "m"$ ü. M.]
]

#uebung-fest[
  Wasser gefriert bei $0 °"C"$ bzw. $32 °"F"$ (Grad Fahrenheit) und siedet bei $100 °"C"$ bzw. $212 °"F"$. Die Umrechnung ist eine lineare Funktion.
  + Bestimmen Sie die Funktion $F(c)$, die einer Temperatur $c$ in °C die Temperatur in °F zuordnet.
    #raum(extra: 0.4cm)[$m = (212 - 32)/(100 - 0) = 1.8$, #h(0.3em) $q = 32$. #h(0.5em) $F(c) = 1.8 c + 32$]
  + Rechnen Sie die normale Körpertemperatur von $37 °"C"$ in °F um.
    #raum(extra: 0.2cm)[$F(37) = 66.6 + 32 = 98.6 °"F"$]
  + Ist die Fahrenheit-Temperatur proportional zur Celsius-Temperatur? Begründen Sie.
    #raum(extra: 0.2cm)[Nein: $q = 32 != 0$. Zum Beispiel ist $20 °"C" = 68 °"F"$, aber $40 °"C" = 104 °"F"$ (nicht das Doppelte).]
  + Bei welcher Temperatur zeigen beide Skalen die gleiche Zahl an?
    #raum(extra: 0.3cm)[$1.8 c + 32 = c => 0.8 c = -32 => c = -40$. Bei $-40 °"C" = -40 °"F"$.]
]

#uebung-fest[
  Ein Schwimmbecken wird mit einer Pumpe gleichmässig geleert. Zwei Stunden nach dem Einschalten der Pumpe sind noch $360 "m"^3$ Wasser im Becken, nach fünf Stunden noch $225 "m"^3$.
  + Bestimmen Sie das Wasservolumen $V(t)$ in Abhängigkeit der Zeit $t$ (in h).
    #raum(extra: 0.4cm)[$m = (225 - 360)/(5 - 2) = -45$; #h(0.3em) $360 = -45 dot 2 + q => q = 450$. #h(0.5em) $V(t) = -45 t + 450$]
  + Was bedeuten $m$ und $q$ in dieser Situation?
    #raum(extra: 0.2cm)[Zu Beginn sind $450 "m"^3$ Wasser im Becken. Die Pumpe fördert $45 "m"^3$ pro Stunde.]
  + Wann ist das Becken leer? Geben Sie eine sinnvolle Definitionsmenge und die Bildmenge an.
    #raum(extra: 0.3cm)[$-45 t + 450 = 0 => t = 10$: nach $10 "h"$. #h(0.5em) $DD = {t sep 0 <= t <= 10}$, #h(0.3em) $V(DD) = {y sep 0 <= y <= 450}$]
]

#uebung-fest[
  Anna und Ben wohnen $36 "km"$ voneinander entfernt. Um 14 Uhr fahren beide mit dem Velo los, einander entgegen auf der gleichen Strasse. Anna fährt mit $18 "km/h"$, Ben mit $12 "km/h"$.
  + Geben Sie für beide die Entfernung von Annas Wohnort in Abhängigkeit der Fahrzeit $t$ (in h) an.
    #raum(extra: 0.2cm)[Anna: $a(t) = 18 t$ (Proportionalität), #h(0.5em) Ben: $b(t) = -12 t + 36$]
  #grid(columns: (auto, 1fr), column-gutter: 1em, align: (center, left + top),
    ks(x: (0, 3), y: (0, 40), ex: 1.8cm, ey: 0.12cm, xgitter: 0.5, xbeschr: 0.5, ygitter: 4, ybeschr: 8,
      xname: [$t$ (h)], yname: [km],
      fkt(t => 18 * t, von: 0, bis: 2, loesung: true, dicke: 1.2pt),
      fkt(t => -12 * t + 36, von: 0, bis: 3, loesung: true, dicke: 1.2pt),
      pkt(1.2, 21.6, loesung: true),
    ),
    [
      #enum.item(2)[Zeichnen Sie die Graphen beider Funktionen.]
      #enum.item(3)[Wann und wo treffen sich die beiden?
        #raum(extra: 0.6cm)[$18 t = -12 t + 36 => 30 t = 36 => t = 1.2$. Nach $1.2 "h" = 72 "min"$, also um 15:12 Uhr, $21.6 "km"$ von Annas Wohnort entfernt.]]
    ],
  )
]
