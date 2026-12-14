#import "/vorlagen/skript/skript-template_v1.typ": *
#import "/vorlagen/bausteine.typ": *

#show: skript.with(
  titel: [Der Funktionsbegriff],
  kopf-rechts: [GYM2],
)

// =====================================================================
= Zuordnungen
// =====================================================================

Im Alltag begegnen uns ständig Zuordnungen: In der Mensa wird jedem Salatteller je nach Gewicht ein Preis zugeordnet, auf der Klassenliste jeder Person ein Geburtsdatum, im Wetterbericht jeder Uhrzeit eine Temperatur. In der Mathematik interessieren uns vor allem Zuordnungen, die *eindeutig* sind.

#uebung[
  Entscheiden Sie, ob jedem Element der ersten Menge *genau ein* Element der zweiten Menge zugeordnet wird. Begründen Sie.
  + Jeder Person der Klasse wird ihr Geburtsdatum zugeordnet.
    #raum[Ja: Jede Person hat genau ein Geburtsdatum.]
  + Jedem Tag des Jahres wird eine Person der Klasse zugeordnet, die an diesem Tag Geburtstag hat.
    #raum[Nein: An manchen Tagen haben mehrere Personen Geburtstag, an den meisten Tagen niemand.]
  + Jeder Zahl wird ihr Quadrat zugeordnet.
    #raum[Ja: Jede Zahl hat genau ein Quadrat.]
  + Jeder positiven Zahl wird eine Zahl zugeordnet, deren Quadrat sie ist.
    #raum[Nein: Zum Beispiel haben $2$ und $-2$ beide das Quadrat $4$.]
  + Jedem Zeitpunkt eines Tages wird die Lufttemperatur in Bern zugeordnet.
    #raum[Ja: Zu jedem Zeitpunkt gibt es genau eine Temperatur.]
]

#definition[Funktion][
  Eine Zuordnung $f$, die jedem Element $x$ einer Menge $DD$ #luecke(min: 3cm)[genau ein] Element $y$ einer Menge $WW$ zuordnet, heisst *Funktion* von $DD$ nach $WW$.

  Schreibweisen: #h(1em) #fdef($f(x)$) #h(1em) oder kurz #h(1em) $y = f(x)$ #h(1em) (lies: «$f$ von $x$»)

  - $DD$ heisst #luecke(min: 4.5cm)[Definitionsmenge]. Ihre Elemente $x$ heissen Argumente oder Stellen.
  - $WW$ heisst #luecke(min: 4.5cm)[Wertemenge]. Wenn nichts anderes angegeben ist, gilt $WW = RR$.
  - $f(x)$ heisst #luecke(min: 4.5cm)[Funktionswert] von $f$ an der Stelle $x$.
  - Der Ausdruck, mit dem man $f(x)$ berechnet, heisst #luecke(min: 4.5cm)[Funktionsterm].
]

*Beispiel:* Für $f(x) = 2x^2 - 3$ gilt:
#v(0.3em)
#grid(columns: (1fr, 1fr, 1fr),
  [$f(2) =$ #luecke(min: 3.2cm)[$2 dot 4 - 3 = 5$]],
  [$f(-1) =$ #luecke(min: 3.2cm)[$2 dot 1 - 3 = -1$]],
  [$f(0) =$ #luecke(min: 3.2cm)[$-3$]],
)

#hinweis[$f$ bezeichnet die Funktion, also die ganze Zuordnungsvorschrift. $f(x)$ ist eine *Zahl*, nämlich der Funktionswert an der Stelle $x$.]

#uebung-fest[
  Gegeben sind $f(x) = 3x - 4$ und $g(x) = x^2 - 2x$.
  + Berechnen Sie $f(2)$, $f(-1)$, $f(0)$ und $f(1/3)$.
    #raum(extra: 0.6cm)[$f(2) = 2$, #h(1em) $f(-1) = -7$, #h(1em) $f(0) = -4$, #h(1em) $f(1/3) = 1 - 4 = -3$]
  + Berechnen Sie $g(3)$, $g(-2)$, $g(0)$ und $g(1/2)$.
    #raum(extra: 0.6cm)[$g(3) = 9 - 6 = 3$, #h(1em) $g(-2) = 4 + 4 = 8$, #h(1em) $g(0) = 0$, #h(1em) $g(1/2) = 1/4 - 1 = -3/4$]
  + Für welches $x$ gilt $f(x) = 11$?
    #raum(extra: 0.9cm)[$3x - 4 = 11 quad => quad 3x = 15 quad => quad x = 5$]
  + Für welche $x$ gilt $g(x) = 0$?
    #raum(extra: 0.9cm)[$x^2 - 2x = x(x - 2) = 0 quad => quad x = 0 "oder" x = 2$]
  + Berechnen Sie $f(a + 1)$ und vereinfachen Sie.
    #raum(extra: 0.9cm)[$f(a + 1) = 3(a + 1) - 4 = 3a - 1$]
]

// =====================================================================
= Darstellungsformen
// =====================================================================

Eine Funktion kann auf vier Arten dargestellt werden: in *Worten* (als Situation), als *Wertetabelle*, als *Graph* und als *Funktionsterm*. Wer eine Funktion verstanden hat, kann zwischen diesen Darstellungen hin- und herwechseln.

*Beispiel:* Ein Taxiunternehmen verlangt eine Grundtaxe von 6 Fr. und zusätzlich 3 Fr. pro gefahrenen Kilometer. Jeder Fahrstrecke $x$ (in km) wird der Fahrpreis $y$ (in Fr.) zugeordnet.

#align(center, table(
  columns: 8, align: center + horizon, inset: 6pt,
  [$x$ (km)], [$0$], [$1$], [$2$], [$3$], [$5$], [$7.5$], [#luecke(min: 1.2cm)[$8$]],
  [$y$ (Fr.)], ..("6", "9", "12", "15", "21", "28.5").map(v => luecke(min: 1.2cm)[$#v$]), [$30$],
))

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, horizon),
  ks(x: (0, 9), y: (0, 33), ex: 0.75cm, ey: 0.13cm, ygitter: 3, ybeschr: 6,
    xname: [$x$ (km)], yname: [$y$ (Fr.)],
    fkt(x => 3 * x + 6, von: 0, loesung: true, dicke: 1.2pt),
    ..range(0, 9).map(k => pkt(k, 3 * k + 6, loesung: true)),
  ),
  [
    Funktionsterm: \
    $f(x) =$ #luecke(min: 3.5cm)[$3x + 6$]

    #v(1em)
    Die Punkte liegen auf einer \
    #luecke(min: 4cm)[Geraden].

    #v(1em)
    Sinnvolle Definitionsmenge: \
    $DD =$ #luecke(min: 3.5cm)[${x in RR sep x >= 0}$]
  ],
)

#uebung-fest[
  + Stellen Sie die Funktion $f(x) = x^2$ für $-2 <= x <= 2$ als Wertetabelle und als Graph dar.
    #align(center, table(
      columns: 10, align: center + horizon, inset: 4pt,
      [$x$], [$-2$], [$-1.5$], [$-1$], [$-0.5$], [$0$], [$0.5$], [$1$], [$1.5$], [$2$],
      [$f(x)$], ..("4", "2.25", "1", "0.25", "0", "0.25", "1", "2.25", "4").map(v => luecke(min: 0.9cm)[$#v$]),
    ))
  #grid(columns: (auto, 1fr), column-gutter: 1.2em, align: (left, horizon),
    ks(x: (-3, 3), y: (-1, 5), ex: 0.45cm,
      fkt(x => x * x, von: -2, bis: 2, loesung: true, dicke: 1.2pt),
    ),
    [
      #enum.item(2)[
        Finden Sie einen Funktionsterm zur folgenden Wertetabelle:
        #v(0.3em)
        #table(
          columns: 7, align: center, inset: 5pt,
          [$x$], [$-2$], [$-1$], [$0$], [$1$], [$2$], [$3$],
          [$y$], [$-7$], [$-4$], [$-1$], [$2$], [$5$], [$8$],
        )
        #raum(extra: 0.3cm)[$f(x) = 3x - 1$ \ (pro Schritt nach rechts nimmt $y$ um $3$ zu; bei $x = 0$ ist $y = -1$)]
      ]
    ],
  )
]

#uebung-fest[
  Lea fährt mit dem Velo von zu Hause zur Schule (4 km). In den ersten 6 Minuten fährt sie gleichmässig 2 km weit. Dann merkt sie, dass sie ihr Sportzeug vergessen hat, und fährt in 4 Minuten auf dem gleichen Weg nach Hause zurück. Dort sucht sie 2 Minuten lang ihre Sachen. Anschliessend fährt sie in 10 Minuten gleichmässig zur Schule.
  + Zeichnen Sie den Graphen der Funktion «Zeit $t$ (min) $|->$ Entfernung $s$ von zu Hause (km)».
    #align(center, ks(x: (0, 25), y: (0, 5), ex: 0.5cm, ey: 0.5cm, xbeschr: 2,
      xname: [$t$ (min)], yname: [$s$ (km)],
      linienzug((0, 0), (6, 2), (10, 0), (12, 0), (22, 4), loesung: true, dicke: 1.2pt),
    ))
  + In welchem Abschnitt fährt Lea am schnellsten? Woran erkennt man das am Graphen?
    #raum(extra: 0.15cm)[Auf dem Rückweg ($2 "km"$ in $4 "min"$, also $30 "km/h"$). Dort ist der Graph am steilsten.]
  + Was bedeutet ein horizontales Stück im Graphen?
    #raum(extra: 0.15cm)[Die Entfernung ändert sich nicht: Lea steht still (oder bewegt sich nicht vom Haus weg).]
]

#hinweis[Ein Graph ist kein Bild der Situation! Der Graph oben steigt und fällt, obwohl der Schulweg vielleicht völlig flach ist. Er zeigt nur, wie die Entfernung von der Zeit abhängt.]

// =====================================================================
= Der Graph einer Funktion
// =====================================================================

#definition[Graph einer Funktion][
  Der *Graph* einer Funktion $f$ ist die Menge aller Punkte #luecke(min: 3.5cm)[$P(x sep f(x))$] mit $x in DD$.
]

Ein Punkt $P(a sep b)$ liegt also genau dann auf dem Graphen von $f$, wenn #luecke(min: 3.5cm)[$f(a) = b$] gilt.

#block(breakable: false)[
#satz[Vertikalentest][
  Eine Kurve im Koordinatensystem ist genau dann der Graph einer Funktion, wenn jede #luecke(min: 3cm)[vertikale] Gerade (Parallele zur $y$-Achse) die Kurve #luecke(min: 4cm)[höchstens einmal] schneidet.
]

*Begründung:* #raum(extra: 0.4cm)[Würde eine vertikale Gerade die Kurve zweimal schneiden, so gehörten zum gleichen $x$-Wert zwei verschiedene $y$-Werte. Die Zuordnung wäre nicht eindeutig.]
]

#uebung-fest[
  Welche der Kurven sind Graphen einer Funktion? Begründen Sie.
    #let klein(..el) = ks(x: (-3, 3), y: (-3, 3), ex: 0.42cm, ..el)
    #align(center, grid(columns: 4, column-gutter: 0.1cm, row-gutter: 0.2cm, align: center,
      klein(fkt(x => 0.5 * x * x - 2, dicke: 1.2pt)),
      klein(kurve(t => (2.5 * calc.cos(t), 2.5 * calc.sin(t)), 0, 2 * calc.pi, dicke: 1.2pt)),
      klein(kurve(t => (0.5 * t * t - 2, t), -3, 3, dicke: 1.2pt)),
      klein(fkt(x => 0.2 * x * x * x - 1.2 * x, dicke: 1.2pt)),
      [(A)], [(B)], [(C)], [(D)],
    ))
    #raum(extra: 0.8cm)[(A) und (D) sind Graphen einer Funktion. Bei (B) und (C) gibt es vertikale Geraden, welche die Kurve zweimal schneiden.]
]

#uebung-fest[
  Welche der Punkte $P(2 sep 5)$, $Q(-1 sep 0)$ und $R(3 sep 10)$ liegen auf dem Graphen von $f(x) = x^2 + 1$?
    #raum(extra: 1.6cm)[$f(2) = 5$: $P$ liegt darauf. #h(1em) $f(-1) = 2 != 0$: $Q$ nicht. #h(1em) $f(3) = 10$: $R$ liegt darauf.]
]

#uebung[
  Erstellen Sie zu jeder Funktion eine Wertetabelle (auf zwei Dezimalstellen gerundet) und zeichnen Sie den Graphen.
  #v(0.2em)
  #grid(columns: (1fr, 1fr), column-gutter: 0.6em, row-gutter: 0.9em,
    basis([a)], $f(x) = x^2 - 2x$, (-1, -0.5, 0, 0.5, 1, 1.5, 2, 2.5, 3), x => x * x - 2 * x,
      ks(x: (-2, 4), y: (-2, 4), ex: 0.66cm, fkt(x => x * x - 2 * x, loesung: true))),
    basis([b)], $f(x) = display(4/(x^2 + 1))$, (-3, -2, -1, -0.5, 0, 0.5, 1, 2, 3), x => 4 / (x * x + 1),
      ks(x: (-3, 3), y: (-1, 5), ex: 0.66cm, fkt(x => 4 / (x * x + 1), loesung: true))),
    basis([c)], $f(x) = display(1/4) x^3 - x$, (-3, -2, -1, 0, 1, 2, 3), x => x * x * x / 4 - x,
      ks(x: (-3, 3), y: (-4, 4), ex: 0.66cm, ey: 0.5cm, fkt(x => x * x * x / 4 - x, loesung: true))),
    basis([d)], $f(x) = sqrt(x + 4)$, (-4, -3, -2, 0, 2, 5), x => calc.sqrt(x + 4),
      ks(x: (-4, 5), y: (-1, 4), ex: 0.45cm, fkt(x => calc.sqrt(x + 4), von: -4, n: 400, loesung: true))),
  )
]

// =====================================================================
= Definitionsmenge, Bildmenge und Nullstellen
// =====================================================================

#definition[Definitionsmenge, Bildmenge, Nullstelle][
  - Die *maximale Definitionsmenge* $DD$ enthält alle Zahlen $x$, für die #luecke(min: 5cm)[$f(x)$ berechnet werden kann].
  - Die *Bildmenge* $f(DD) = {f(x) sep x in DD}$ ist die Menge aller #luecke(min: 4cm)[Funktionswerte], die $f$ tatsächlich annimmt. Es gilt $f(DD) subset.eq WW$.
  - Eine Stelle $x$ mit #luecke(min: 3cm)[$f(x) = 0$] heisst *Nullstelle* von $f$. Dort schneidet oder berührt der Graph die #luecke(min: 3cm)[$x$-Achse].
]

*Wertemenge und Bildmenge:* Für #fdef($x^2$, d: $RR$, w: $RR$) ist die Wertemenge $WW = RR$, die Bildmenge aber nur #luecke(min: 3.5cm)[${y in RR sep y >= 0}$]. Die Zahl $-1$ liegt zwar in $WW$, wird aber nie als Funktionswert angenommen. Die Wertemenge legt man fest, die Bildmenge muss man bestimmen.

#block(breakable: false)[
  *Beispiele:*
  #align(center, table(
    columns: 4, align: center + horizon, inset: 6pt,
    [], [$f(x) = x^2 - 4$], [$g(x) = 1/x$], [$h(x) = sqrt(x)$],
    [Graph],
    ks(x: (-3, 3), y: (-5, 3), ex: 0.3cm, fkt(x => x * x - 4, dicke: 1.1pt)),
    ks(x: (-3, 3), y: (-4, 4), ex: 0.3cm,
      fkt(x => 1 / x, von: -3, bis: -0.1, dicke: 1.1pt), fkt(x => 1 / x, von: 0.1, bis: 3, dicke: 1.1pt)),
    ks(x: (-1, 5), y: (-1, 3), ex: 0.3cm, fkt(x => calc.sqrt(x), von: 0, n: 400, dicke: 1.1pt)),
    [$DD$], luecke(min: 3cm)[$RR$], luecke(min: 3cm)[$RR without {0}$], luecke(min: 3cm)[${x in RR sep x >= 0}$],
    [$f(DD)$], luecke(min: 3cm)[${y in RR sep y >= -4}$], luecke(min: 3cm)[$RR without {0}$], luecke(min: 3cm)[${y in RR sep y >= 0}$],
    [Nullstellen], luecke(min: 3cm)[$x = -2, x = 2$], luecke(min: 3cm)[keine], luecke(min: 3cm)[$x = 0$],
  ))
]

#uebung-fest[
  Bestimmen Sie jeweils die maximale Definitionsmenge und die Nullstellen.
  #let teil(bst, term, loesung) = [
    #bst #h(0.3em) #term
    #raum(extra: 1cm, loesung)
  ]
  #grid(columns: (1fr, 1fr), column-gutter: 1.5em, row-gutter: 0.6em,
    teil([a)], $f(x) = 2x - 6$)[
      Kein Nenner, keine Wurzel: $DD = RR$ \
      $2x - 6 = 0 => x = 3$
    ],
    teil([b)], $g(x) = display(1/(x - 2))$)[
      $x - 2 != 0 => x != 2$: #h(0.3em) $DD = RR without {2}$ \
      Zähler $1 != 0$: keine Nullstelle
    ],
    teil([c)], $h(x) = sqrt(x + 3)$)[
      $x + 3 >= 0$: #h(0.3em) $DD = {x in RR sep x >= -3}$ \
      $sqrt(x + 3) = 0 => x = -3$
    ],
    teil([d)], $k(x) = x^2 - 9$)[
      $DD = RR$ \
      $x^2 - 9 = 0 => x^2 = 9 => x = plus.minus 3$
    ],
    teil([e)], $m(x) = x^2 + 1$)[
      $DD = RR$ \
      $x^2 + 1 >= 1 > 0$: keine Nullstelle
    ],
    teil([f)], $n(x) = display((x - 1)/(x + 4))$)[
      $x + 4 != 0 => x != -4$: #h(0.3em) $DD = RR without {-4}$ \
      $x - 1 = 0 => x = 1$
    ],
  )
]

#uebung-fest[
  Die Abbildung zeigt den vollständigen Graphen einer Funktion $f$.
  #grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, top),
    ks(x: (-5, 5), y: (-3, 4), ex: 0.48cm,
      linienzug((-4, 1), (-2, 3), (1, 0), (2, -2), (4, 0), dicke: 1.2pt),
      pkt(-4, 1), pkt(4, 0),
    ),
    [
      + Bestimmen Sie die Definitionsmenge $DD$ und die Bildmenge $f(DD)$.
        #raum(extra: 0.7cm)[$DD = {x sep -4 <= x <= 4}$, #h(0.5em) $f(DD) = {y sep -2 <= y <= 3}$]
      + Bestimmen Sie $f(-2)$, $f(0)$ und $f(2)$.
        #raum(extra: 0.7cm)[$f(-2) = 3$, #h(0.5em) $f(0) = 1$, #h(0.5em) $f(2) = -2$]
      + Bestimmen Sie die Nullstellen von $f$.
        #raum(extra: 0.7cm)[$x = 1$ und $x = 4$]
      + Für welche $x$ gilt $f(x) = 1$?
        #raum(extra: 0.7cm)[$x = -4$ und $x = 0$]
    ],
  )
]
